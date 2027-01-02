package main

import (
	"bufio"
	"encoding/binary"
	"errors"
	"fmt"
	"io"
)

// The part of MQTT 3.1.1 this needs.
const (
	pktConnect = 0x10
	pktConnack = 0x20
	pktPublish = 0x30
	pktPuback  = 0x40
	pktPingreq = 0xC0
)

func packet(header byte, body []byte) []byte {
	out := []byte{header}
	for n := len(body); ; {
		digit := byte(n % 128)
		n /= 128
		if n > 0 {
			digit |= 0x80
		}
		out = append(out, digit)
		if n == 0 {
			return append(out, body...)
		}
	}
}

func appendString(b []byte, s string) []byte {
	return append(binary.BigEndian.AppendUint16(b, uint16(len(s))), s...)
}

func connectPacket(cfg config) []byte {
	flags := byte(0x02 | 0x04 | 0x08 | 0x20) // clean session; will: set, QoS 1, retained
	if cfg.user != "" {
		flags |= 0x80
		if cfg.pass != "" {
			flags |= 0x40
		}
	}
	b := append(appendString(nil, "MQTT"), 4, flags)
	b = binary.BigEndian.AppendUint16(b, uint16(cfg.keepAlive.Seconds()))
	b = appendString(b, cfg.clientID)
	b = appendString(appendString(b, cfg.statusTopic), "offline")
	if cfg.user != "" {
		b = appendString(b, cfg.user)
		if cfg.pass != "" {
			b = appendString(b, cfg.pass)
		}
	}
	return packet(pktConnect, b)
}

func publishPacket(id uint16, topic, payload string, retain bool) []byte {
	header := byte(pktPublish | 0x02) // QoS 1
	if retain {
		header |= 0x01
	}
	b := binary.BigEndian.AppendUint16(appendString(nil, topic), id)
	return packet(header, append(b, payload...))
}

func readConnack(br *bufio.Reader) error {
	header, body, err := readPacket(br)
	if err != nil {
		return err
	}
	if header&0xF0 != pktConnack || len(body) < 2 {
		return errors.New("the broker did not answer with a CONNACK")
	}
	if body[1] != 0 {
		return fmt.Errorf("the broker refused the connection, code %d", body[1])
	}
	return nil
}

func readPacket(br *bufio.Reader) (byte, []byte, error) {
	header, err := br.ReadByte()
	if err != nil {
		return 0, nil, err
	}
	n := 0
	for shift := 0; ; shift += 7 {
		if shift > 21 {
			return 0, nil, errors.New("malformed packet length")
		}
		b, err := br.ReadByte()
		if err != nil {
			return 0, nil, err
		}
		n |= int(b&0x7F) << shift
		if b&0x80 == 0 {
			break
		}
	}
	if n > 1<<20 {
		return 0, nil, errors.New("packet too large")
	}
	body := make([]byte, n)
	_, err = io.ReadFull(br, body)
	return header, body, err
}
