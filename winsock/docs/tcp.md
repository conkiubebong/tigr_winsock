# TCP sockets

Everything on this page is imported from `ws_sock`. A socket is a plain `int` (the Winsock `SOCKET`). Every socket the module creates is non-blocking, and waiting always takes a timeout or a deadline.

## Server and client

```tigr
from ws_sock import ws_listen, ws_local_port, ws_connect, ws_accept, ws_set_nodelay, ws_send_all, ws_recv_exact, ws_recv_some, ws_shutdown, ws_close, ws_deadline, ws_err_name, WS_SHUT_WR

def main() -> None:
    lfd: int = ws_listen(0)
    if lfd < 0:
        print("listen: " + ws_err_name(lfd))
        return
    cfd: int = ws_connect("127.0.0.1", ws_local_port(lfd), 3000)
    if cfd < 0:
        print("connect: " + ws_err_name(cfd))
        ws_close(lfd)
        return
    sfd: int = ws_accept(lfd, 3000)
    if sfd < 0:
        print("accept: " + ws_err_name(sfd))
        ws_close(cfd)
        ws_close(lfd)
        return
    ws_set_nodelay(cfd, True)

    out: bytearray = bytearray(8)
    for i in range(8):
        out[i] = u8(65 + i)
    print(ws_send_all(cfd, out, 0, 8, ws_deadline(2000)))       # 8
    ws_shutdown(cfd, WS_SHUT_WR)                                # send FIN

    got: bytearray = bytearray(8)
    print(ws_recv_exact(sfd, got, 0, 8, ws_deadline(2000)))     # 8
    print(got.decode_utf8(8))                                   # ABCDEFGH
    print(ws_recv_some(sfd, got, 0, 8, 2000))                   # 0: the peer closed its side

    ws_close(sfd)
    ws_close(cfd)
    ws_close(lfd)

main()
```

## Connecting and listening

| Function | Result |
|---|---|
| `ws_connect(host: str, port: int, timeout_ms: int) -> int` | Connected socket, or `-code` (`-WSAECONNREFUSED`, `-WSAETIMEDOUT`, ...). `port` is 1 to 65535. The socket is closed on failure. |
| `ws_listen(port: int) -> int` | Listener on `127.0.0.1` only, backlog 128. Port 0 picks a free port. |
| `ws_listen_on(host: str, port: int, backlog: int) -> int` | Listener on the given IPv4 address, for example `"0.0.0.0"` for all interfaces. |
| `ws_local_port(fd: int) -> int` | The bound port, or `-code`. |
| `ws_accept(lfd: int, timeout_ms: int) -> int` | New non-blocking socket, or `-WSAETIMEDOUT` when nobody connected. |

`host` is a dotted IPv4 address, `"localhost"` (always 127.0.0.1) or a name resolved with `getaddrinfo` (first IPv4 result).

## Timeouts and deadlines

- `timeout_ms` is relative. 0 means one attempt without waiting; a negative value waits forever.
- `deadline_ms` is an absolute time on the `ws_now_ms()` clock; a negative value means no deadline.

One deadline can bound a whole exchange of several reads and writes.

| Function | Result |
|---|---|
| `ws_now_ms() -> int` | Monotonic milliseconds. Only differences are meaningful. |
| `ws_deadline(timeout_ms: int) -> int` | `ws_now_ms() + timeout_ms`, or -1 for a negative timeout. |
| `ws_remaining(deadline_ms: int) -> int` | Milliseconds left, 0 when passed, -1 for no deadline. |

## Sending and receiving

Buffers are `bytearray` (`list[u8]`). `off` with `n` or `cap` selects a range that must lie inside the buffer, otherwise the call returns `-WSAEFAULT` without touching the socket.

| Function | Result |
|---|---|
| `ws_send_all(fd, buf, off, n, deadline_ms) -> int` | `n` once everything is sent, or `-code`. |
| `ws_recv_exact(fd, buf, off, n, deadline_ms) -> int` | `n` once everything arrived, `-WS_E_EOF` if the peer closed first, or `-code`. |
| `ws_send_text(fd, text: str, deadline_ms) -> int` | `ws_send_all` of the UTF-8 bytes of `text`. |
| `ws_send_some(fd, buf, off, n) -> int` | One non-blocking send: bytes accepted, 0 if it would block, or `-code`. |
| `ws_recv_some(fd, buf, off, cap, timeout_ms) -> int` | Waits for the first byte: bytes received, 0 if the peer closed its side, `-WSAETIMEDOUT`, or `-code`. `cap` 0 gives `-WSAEINVAL`. |
| `ws_last_count() -> int` | Bytes moved by the last `ws_send_all` or `ws_recv_exact`, also after a failure. |

One `ws_send_some` or `ws_recv_some` call moves at most `WS_IO_CHUNK` (65536) bytes, so loop on short counts. `ws_send_all` and `ws_recv_exact` already loop.

## Options and closing

| Function | Result |
|---|---|
| `ws_set_nodelay(fd, on: bool) -> int` | `TCP_NODELAY`: 0 or `-code`. |
| `ws_get_nodelay(fd) -> int` | 1, 0 or `-code`. |
| `ws_set_nonblocking(fd, on: bool) -> int` | 0 or `-code`. The module's waiting functions expect non-blocking sockets. |
| `ws_so_error(fd) -> int` | Pending `SO_ERROR` code (0 is none), or `-code`. |
| `ws_shutdown(fd, how: int) -> int` | `WS_SHUT_RD`, `WS_SHUT_WR` or `WS_SHUT_BOTH`. |
| `ws_close(fd) -> int` | 0 or `-code`. A negative `fd` is ignored. Do not close a socket twice: the handle may have been reused. |

## Address helpers

`ws_parse_ipv4(text)` returns the address as an `int` or -1, `ws_ipv4_text(addr)` formats it, `ws_resolve_ipv4(host)` returns the address or `-code`, and `ws_sockaddr_in(addr, port)` builds the 16-byte `sockaddr_in`.

See also [Polling](polling.md) and [Errors](errors.md).
