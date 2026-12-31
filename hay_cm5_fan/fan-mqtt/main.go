// fan-mqtt keeps one MQTT connection open for the fan daemon, which is a shell
// script. With mosquitto_pub every value was a connection of its own, and the
// broker logs three lines for each: 17,000 an hour on one device.
//
// Requests are lines on stdin, answers are lines on stdout, one for one:
//
//	<0|1 retain> TAB <topic> TAB <payload>   publish at QoS 1
//	?                                        is the broker there?
//
//	ok     done
//	new    done, and this is a connection the daemon has not seen: the broker
//	       may have lost its retained messages, so publish everything again
//	err    not done
//
// An answer never waits for a connection, only up to ackTimeout for the
// broker's receipt: the daemon also controls the fan.
//
// MQTT_HOST, MQTT_PORT, MQTT_USER, MQTT_PASS and MQTT_STATUS_TOPIC come from
// the environment. The status topic reads "online" while connected; the broker
// sets it to "offline" (last will) when the connection drops.
package main

import (
	"bufio"
	"errors"
	"fmt"
	"io"
	"net"
	"os"
	"strings"
	"sync"
	"time"
)

type config struct {
	addr, clientID, user, pass, statusTopic string

	dialTimeout, ackTimeout, keepAlive, minBackoff, maxBackoff time.Duration
}

type session struct {
	conn net.Conn
	acks chan uint16
	done chan struct{}
	wmu  sync.Mutex
	id   uint16 // of the last publish; one goroutine publishes at a time
}

type client struct {
	cfg config

	mu      sync.Mutex
	current *session
	fresh   bool // connected since the last answer that said so
}

func (s *session) write(b []byte, timeout time.Duration) error {
	s.wmu.Lock()
	defer s.wmu.Unlock()
	_ = s.conn.SetWriteDeadline(time.Now().Add(timeout))
	_, err := s.conn.Write(b)
	return err
}

// connect opens a session and announces the daemon as online.
func (c *client) connect() error {
	conn, err := net.DialTimeout("tcp", c.cfg.addr, c.cfg.dialTimeout)
	if err != nil {
		return err
	}
	_ = conn.SetDeadline(time.Now().Add(c.cfg.dialTimeout))
	br := bufio.NewReader(conn)
	if _, err = conn.Write(connectPacket(c.cfg)); err == nil {
		err = readConnack(br)
	}
	if err != nil {
		conn.Close()
		return err
	}
	_ = conn.SetDeadline(time.Time{})

	s := &session{conn: conn, acks: make(chan uint16, 1), done: make(chan struct{})}
	go c.read(s, br)
	go c.ping(s)
	if err := c.publish(s, c.cfg.statusTopic, "online", true); err != nil {
		conn.Close()
		return err
	}
	c.mu.Lock()
	c.current, c.fresh = s, true
	c.mu.Unlock()
	return nil
}

// maintain reconnects whenever the session ends.
func (c *client) maintain() {
	for {
		c.mu.Lock()
		s := c.current
		c.mu.Unlock()
		<-s.done
		c.mu.Lock()
		c.current = nil
		c.mu.Unlock()
		for backoff := c.cfg.minBackoff; c.connect() != nil; backoff = min(backoff*2, c.cfg.maxBackoff) {
			time.Sleep(backoff)
		}
	}
}

func (c *client) read(s *session, br *bufio.Reader) {
	defer close(s.done)
	defer s.conn.Close()
	for {
		// The broker answers a ping every keepAlive, so silence means it is gone.
		_ = s.conn.SetReadDeadline(time.Now().Add(c.cfg.keepAlive * 2))
		header, body, err := readPacket(br)
		if err != nil {
			return
		}
		if header&0xF0 == pktPuback && len(body) >= 2 {
			select {
			case s.acks <- uint16(body[0])<<8 | uint16(body[1]):
			default:
			}
		}
	}
}

func (c *client) ping(s *session) {
	t := time.NewTicker(c.cfg.keepAlive)
	defer t.Stop()
	for {
		select {
		case <-s.done:
			return
		case <-t.C:
			if s.write([]byte{pktPingreq, 0}, c.cfg.ackTimeout) != nil {
				s.conn.Close()
				return
			}
		}
	}
}

// publish sends one message and waits for the broker's receipt. A session that
// does not deliver one is closed, so that maintain replaces it.
func (c *client) publish(s *session, topic, payload string, retain bool) error {
	s.id++
	if s.id == 0 {
		s.id = 1
	}
	id := s.id
	if err := s.write(publishPacket(id, topic, payload, retain), c.cfg.ackTimeout); err != nil {
		s.conn.Close()
		return err
	}
	timeout := time.After(c.cfg.ackTimeout)
	for {
		select {
		case got := <-s.acks:
			if got == id {
				return nil
			}
		case <-s.done:
			return errors.New("connection lost")
		case <-timeout:
			s.conn.Close()
			return errors.New("no receipt from the broker")
		}
	}
}

func (c *client) answer(line string) string {
	c.mu.Lock()
	s := c.current
	c.mu.Unlock()
	if s == nil {
		return "err"
	}
	if line == "?" {
		select {
		case <-s.done:
			return "err"
		default:
		}
	} else {
		f := strings.SplitN(line, "\t", 3)
		if len(f) != 3 || f[1] == "" {
			return "err"
		}
		if c.publish(s, f[1], f[2], f[0] == "1") != nil {
			return "err"
		}
	}
	c.mu.Lock()
	defer c.mu.Unlock()
	if c.fresh && c.current == s {
		c.fresh = false
		return "new"
	}
	return "ok"
}

// serve answers requests until stdin ends, which is when the daemon has gone.
// The connection is then dropped without a DISCONNECT, so the last will fires.
func (c *client) serve(in io.Reader, out io.Writer) error {
	sc := bufio.NewScanner(in)
	sc.Buffer(nil, 1<<20)
	for sc.Scan() {
		if _, err := fmt.Fprintln(out, c.answer(sc.Text())); err != nil {
			return err
		}
	}
	return sc.Err()
}

func main() {
	host, _ := os.Hostname()
	c := &client{cfg: config{
		addr:        net.JoinHostPort(os.Getenv("MQTT_HOST"), os.Getenv("MQTT_PORT")),
		clientID:    "hay_cm5_fan-" + host,
		user:        os.Getenv("MQTT_USER"),
		pass:        os.Getenv("MQTT_PASS"),
		statusTopic: os.Getenv("MQTT_STATUS_TOPIC"),
		dialTimeout: 5 * time.Second,
		ackTimeout:  3 * time.Second,
		keepAlive:   30 * time.Second,
		minBackoff:  time.Second,
		maxBackoff:  30 * time.Second,
	}}
	if c.cfg.statusTopic == "" {
		fmt.Fprintln(os.Stderr, "fan-mqtt: MQTT_STATUS_TOPIC is not set")
		os.Exit(2)
	}
	// The first connection is made before anything is answered: whoever starts
	// this wants to know whether these settings work.
	if err := c.connect(); err != nil {
		fmt.Fprintln(os.Stderr, "fan-mqtt:", err)
		os.Exit(1)
	}
	go c.maintain()
	if err := c.serve(os.Stdin, os.Stdout); err != nil {
		fmt.Fprintln(os.Stderr, "fan-mqtt:", err)
		os.Exit(1)
	}
}
