#!/usr/bin/env python3
"""fakenet.py: the Week 7 fake internet. Runs in its own container on the lab's internal network.

  DNS  (udp/53)  answers EVERY name with this container's address, so samples find "their" server.
  HTTP (tcp/80)  logs each request and answers it. A GhostBeacon check-in (GET path?id=..&c=..)
                 gets a reply with "sleep=5" and an order token; anything else gets a plain page.
  TLS  (tcp/443) accepts the connection and closes it (enough for "is the server up?" checks).

Everything it sees goes to stdout and to LOG (default /workspace/week07-fakenet/fakenet.log).
Nothing here reaches the real internet: the lab network is internal.
"""
import hashlib
import os
import socket
import socketserver
import struct
import sys
import threading
import time
from urllib.parse import parse_qs, urlsplit

IP = os.environ.get("FAKENET_IP", "10.30.7.53")
LOG = os.environ.get("FAKENET_LOG", "/workspace/week07-fakenet/fakenet.log")
FLAG = "CYB307" "{%s}"   # split so the source holds no flag-shaped text
_lock = threading.Lock()


def log(kind, msg):
    line = f"{time.strftime('%H:%M:%S')} {kind:4} {msg}"
    with _lock:
        print(line, flush=True)
        try:
            with open(LOG, "a", encoding="utf-8") as f:
                f.write(line + "\n")
        except OSError:
            pass


def order_token(path, camp):
    """What the fake C2 hands a check-in: depends only on the beacon's own path and campaign."""
    return FLAG % hashlib.sha256(f"cyb307-week07:payload:{path}:{camp}".encode()).hexdigest()[:12]


# ---------------------------------------------------------------- DNS
def dns_answer(q):
    """Builds a reply to one DNS query: an A record with IP for every A question, else empty."""
    tid, flags, qd = struct.unpack(">HHH", q[:6])
    i, labels = 12, []
    while q[i]:
        n = q[i]
        labels.append(q[i + 1:i + 1 + n].decode("ascii", "replace"))
        i += n + 1
    qtype, _ = struct.unpack(">HH", q[i + 1:i + 5])
    question = q[12:i + 5]
    name = ".".join(labels)
    ans = b""
    if qtype == 1:
        ans = b"\xc0\x0c" + struct.pack(">HHIH", 1, 1, 60, 4) + socket.inet_aton(IP)
    rflags = 0x8180 | (flags & 0x0100)
    hdr = struct.pack(">HHHHHH", tid, rflags, 1, 1 if ans else 0, 0, 0)
    return name, qtype, hdr + question + ans


def dns_server():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.bind(("0.0.0.0", 53))
    types = {1: "A", 28: "AAAA"}
    while True:
        q, addr = s.recvfrom(512)
        try:
            name, qtype, reply = dns_answer(q)
        except (IndexError, struct.error):
            continue
        log("dns", f"{addr[0]} asked {types.get(qtype, qtype)} {name} -> {IP if qtype == 1 else 'none'}")
        s.sendto(reply, addr)


# ---------------------------------------------------------------- HTTP and 443
class HTTP(socketserver.BaseRequestHandler):
    def handle(self):
        self.request.settimeout(5)
        data = b""
        try:
            while b"\r\n\r\n" not in data and len(data) < 8192:
                chunk = self.request.recv(1024)
                if not chunk:
                    break
                data += chunk
        except OSError:
            pass
        head = data.decode("latin-1").split("\r\n")
        line = head[0] if head else ""
        hdrs = {h.split(":", 1)[0].lower(): h.split(":", 1)[1].strip() for h in head[1:] if ":" in h}
        log("http", f"{self.client_address[0]} {line!r} Host={hdrs.get('host', '')!r} UA={hdrs.get('user-agent', '')!r}")
        parts = line.split(" ")
        body = "<html><body>It works.</body></html>\n"
        if len(parts) >= 2 and parts[0] == "GET":
            u = urlsplit(parts[1])
            qs = parse_qs(u.query)
            if "id" in qs and "c" in qs:
                body = f"ok\nsleep=5\norder={order_token(u.path, qs['c'][0])}\n"
        resp = f"HTTP/1.0 200 OK\r\nContent-Type: text/plain\r\nContent-Length: {len(body)}\r\n\r\n{body}"
        try:
            self.request.sendall(resp.encode())
        except OSError:
            pass


class TLS(socketserver.BaseRequestHandler):
    def handle(self):
        log("tls", f"{self.client_address[0]} connected to port 443 (closed at once)")


class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True


def main():
    os.makedirs(os.path.dirname(LOG), exist_ok=True)
    for port, h in ((80, HTTP), (443, TLS)):
        threading.Thread(target=Server(("0.0.0.0", port), h).serve_forever, daemon=True).start()
    log("info", f"fakenet up on {IP}: dns/53 http/80 tls/443")
    dns_server()


if __name__ == "__main__":
    sys.exit(main())
