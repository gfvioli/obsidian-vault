---
id: "TCP vs UDP"
aliases:
  - TCP
  - UDP
tags:
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# TCP vs UDP

**Up:** [[Networking MOC]]

| | TCP | UDP |
|---|---|---|
| Connection | 3-way handshake (SYN, SYN-ACK, ACK) | connectionless |
| Reliability | ordered, retransmits, flow/congestion control | fire and forget |
| Overhead | higher | lower |
| Used by | [[HTTP]]/1.1, HTTP/2, SSH, DBs | [[DNS]] (mostly), VoIP, video, QUIC/HTTP/3, WireGuard |

## Useful commands
```bash
ss -tulpn            # listening TCP/UDP sockets + processes
nc -zv host 443      # is the TCP port open?
tcpdump -i any port 53 -n
```

## Gotchas
- DNS falls back to TCP for large responses.
- Connection-refused (RST) vs timeout (dropped by firewall/SG) tell you different things.

## Related
- [[OSI Model]]

## References
- [RFC 9293: TCP](https://www.rfc-editor.org/info/rfc9293/)
- [RFC 768: UDP](https://www.rfc-editor.org/info/rfc768/)
- [Cloudflare: TCP vs UDP](https://www.cloudflare.com/learning/ddos/glossary/user-datagram-protocol-udp/)
