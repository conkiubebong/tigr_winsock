# Polling many sockets

`WsPoller` (import it from `ws_sock` or `winsock`) checks many sockets with one `WSAPoll` call.

```tigr
from ws_sock import WsPoller, WS_WANT_READ, ws_listen, ws_local_port, ws_connect, ws_accept, ws_send_text, ws_recv_some, ws_deadline, ws_close

def main() -> None:
    lfd: int = ws_listen(0)
    cfd: int = ws_connect("127.0.0.1", ws_local_port(lfd), 3000)

    p: WsPoller = WsPoller()
    p.add(lfd, WS_WANT_READ)              # a readable listener has a pending connection
    print(p.wait(3000))                   # 1
    sfd: int = ws_accept(lfd, 0)
    p.remove(lfd)

    p.add(sfd, WS_WANT_READ)
    ws_send_text(cfd, "ping", ws_deadline(1000))
    buf: bytearray = bytearray(16)
    if p.wait(3000) > 0 and sfd in p.readable:
        n: int = ws_recv_some(sfd, buf, 0, 16, 0)
        print(buf.decode_utf8(n))         # ping

    ws_close(sfd)
    ws_close(cfd)
    ws_close(lfd)

main()
```

## Methods

| Method | Effect |
|---|---|
| `add(fd, flags)` | Register `fd`, or replace its flags. Flags are `WS_WANT_READ`, `WS_WANT_WRITE` or both. |
| `set(fd, flags)` | Same as `add`. |
| `remove(fd)` | Unregister. The order of the remaining sockets may change. |
| `count()` | Number of registered sockets. |
| `index_of(fd)` | Position of `fd`, or -1. |
| `wait(timeout_ms)` | Returns the number of sockets with events, 0 on timeout, or `-code`. A negative timeout waits forever. |

After `wait`, three lists hold the results:

- `readable`: data, a pending connection, end of stream or a reset.
- `writable`: room to send.
- `errored`: `POLLERR`, `POLLHUP` or `POLLNVAL`.

A socket with `POLLERR` or `POLLHUP` and read interest is also listed in `readable`, so the next receive reports the end of stream or the error.

Sockets with flags 0 stay registered but are not polled. If nothing is left to poll, `wait` returns 0 immediately. Each `wait` scans the list linearly and rebuilds the `WSAPOLLFD` array.

## Waiting on one socket

`ws_wait(fd, events, timeout_ms)` calls `WSAPoll` for one socket. `events` is `WS_POLLIN` or `WS_POLLWRNORM`. It returns the `revents` bits, 0 on timeout, or `-code` (`-WSAENOTSOCK` for a handle that is not a socket).
