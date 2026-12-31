package main

import (
	"bufio"
	"encoding/binary"
	"fmt"
	"io"
	"net"
	"strings"
	"testing"
	"time"
)

// broker accepts connections, checks the CONNECT and acknowledges publishes.
type broker struct {
	ln       net.Listener
	connects chan []byte
	messages chan string
	conns    chan net.Conn
	mute     chan bool // when true: no receipts
}

func startBroker(t *testing.T, addr string, code byte) *broker {
	t.Helper()
	ln, err := net.Listen("tcp", addr)
	if err != nil {
		t.Fatal(err)
	}
	b := &broker{ln, make(chan []byte, 9), make(chan string, 99), make(chan net.Conn, 9), make(chan bool, 1)}
	t.Cleanup(func() { ln.Close() })
	go func() {
		for {
			conn, err := ln.Accept()
			if err != nil {
				return
			}
			go b.serve(conn, code)
		}
	}()
	return b
}

func (b *broker) serve(conn net.Conn, code byte) {
	br := bufio.NewReader(conn)
	mute := false
	for {
		header, body, err := readPacket(br)
		if err != nil {
			return
		}
		switch header & 0xF0 {
		case pktConnect:
			b.connects <- body
			conn.Write([]byte{pktConnack, 2, 0, code})
			b.conns <- conn
		case pktPublish:
			n := int(binary.BigEndian.Uint16(body))
			b.messages <- fmt.Sprintf("%d %s %s", header&1, body[2:2+n], body[4+n:])
			select {
			case mute = <-b.mute:
			default:
			}
			if !mute {
				conn.Write([]byte{pktPuback, 2, body[2+n], body[3+n]})
			}
		case pktPingreq:
			conn.Write([]byte{0xD0, 0})
		}
	}
}

func testClient(addr string) *client {
	return &client{cfg: config{addr: addr, clientID: "fan", user: "u", pass: "p", statusTopic: "fan/status",
		dialTimeout: time.Second, ackTimeout: 300 * time.Millisecond, keepAlive: 5 * time.Second,
		minBackoff: 20 * time.Millisecond, maxBackoff: 40 * time.Millisecond}}
}

func expect(t *testing.T, b *broker, want string) {
	t.Helper()
	select {
	case got := <-b.messages:
		if got != want {
			t.Fatalf("broker got %q, want %q", got, want)
		}
	case <-time.After(2 * time.Second):
		t.Fatalf("broker never got %q", want)
	}
}

func eventually(t *testing.T, c *client, line, want string) {
	t.Helper()
	var got string
	for range 100 {
		if got = c.answer(line); got == want {
			return
		}
		time.Sleep(20 * time.Millisecond)
	}
	t.Fatalf("%q is answered %q, want %q", line, got, want)
}

func TestPublishesOverOneConnection(t *testing.T) {
	b := startBroker(t, "127.0.0.1:0", 0)
	c := testClient(b.ln.Addr().String())
	if err := c.connect(); err != nil {
		t.Fatal(err)
	}
	go c.maintain()
	expect(t, b, "1 fan/status online")

	long := strings.Repeat("x", 300) // a length that takes two bytes
	in := "1\ta/state\t42\n0\ta/attributes\t{\"a\":\t1}\n1\ta/config\t\n?\nnonsense\n1\ta/long\t" + long + "\n"
	var out strings.Builder
	if err := c.serve(strings.NewReader(in), &out); err != nil {
		t.Fatal(err)
	}
	if want := "new\nok\nok\nok\nerr\nok\n"; out.String() != want {
		t.Fatalf("answers %q, want %q", out.String(), want)
	}
	for _, want := range []string{"1 a/state 42", "0 a/attributes {\"a\":\t1}", "1 a/config ", "1 a/long " + long} {
		expect(t, b, want)
	}
	if n := len(b.connects); n != 1 {
		t.Fatalf("%d connections, want 1", n)
	}
	body := string(<-b.connects)
	if !strings.Contains(body, "\x00\x0afan/status\x00\x07offline\x00\x01u\x00\x01p") {
		t.Fatalf("CONNECT has no last will or credentials: %q", body)
	}
}

func TestReconnectsAndSaysSo(t *testing.T) {
	b := startBroker(t, "127.0.0.1:0", 0)
	c := testClient(b.ln.Addr().String())
	if err := c.connect(); err != nil {
		t.Fatal(err)
	}
	go c.maintain()
	eventually(t, c, "?", "new")
	eventually(t, c, "?", "ok")

	// The broker goes away: answers are "err", at once.
	addr := b.ln.Addr().String()
	b.ln.Close()
	(<-b.conns).Close()
	eventually(t, c, "?", "err")
	start := time.Now()
	if got := c.answer("1\ta\tb"); got != "err" || time.Since(start) > 100*time.Millisecond {
		t.Fatalf("while disconnected: %q after %v", got, time.Since(start))
	}

	// It comes back, without its retained messages.
	b = startBroker(t, addr, 0)
	expect(t, b, "1 fan/status online")
	eventually(t, c, "?", "new")
	eventually(t, c, "?", "ok")
}

func TestNoReceiptIsAnError(t *testing.T) {
	b := startBroker(t, "127.0.0.1:0", 0)
	c := testClient(b.ln.Addr().String())
	if err := c.connect(); err != nil {
		t.Fatal(err)
	}
	go c.maintain()
	expect(t, b, "1 fan/status online")
	b.mute <- true
	if got := c.answer("1\ta\tb"); got != "err" {
		t.Fatalf("a publish without a receipt is answered %q", got)
	}
	// The dead session is replaced.
	eventually(t, c, "1\ta\tb", "new")
}

func TestRefusedConnection(t *testing.T) {
	b := startBroker(t, "127.0.0.1:0", 5)
	if err := testClient(b.ln.Addr().String()).connect(); err == nil || !strings.Contains(err.Error(), "code 5") {
		t.Fatalf("a refused connection gives %v", err)
	}
}

func TestReadPacketRejectsBadLengths(t *testing.T) {
	for _, in := range []string{"\x30\xff\xff\xff\xff\x01", "\x30\xff\xff\xff\x7f", "\x30\x05ab"} {
		if _, _, err := readPacket(bufio.NewReader(strings.NewReader(in))); err == nil || err == io.EOF {
			t.Errorf("%q: error %v", in, err)
		}
	}
}
