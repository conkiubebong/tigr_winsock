# tigr-winsock

Native IPv4 TCP sockets and ADB host protocol transport for Tigr on Windows x64, written over `ws2_32.dll`. Sockets are non-blocking; waiting uses explicit timeouts and deadlines. Windows x64 is the only supported platform.

## Install

```
daomai install tigr-winsock
```

## Quick start

A loopback connection with both ends in one program. It prints `hello`.

```tigr
from ws_sock import ws_listen, ws_local_port, ws_connect, ws_accept, ws_send_text, ws_recv_exact, ws_deadline, ws_close

def main() -> None:
    lfd: int = ws_listen(0)                      # 127.0.0.1, any free port
    cfd: int = ws_connect("127.0.0.1", ws_local_port(lfd), 3000)
    sfd: int = ws_accept(lfd, 3000)
    ws_send_text(cfd, "hello", ws_deadline(1000))
    buf: bytearray = bytearray(5)
    if ws_recv_exact(sfd, buf, 0, 5, ws_deadline(1000)) == 5:
        print(buf.decode_utf8(5))
    ws_close(cfd)
    ws_close(sfd)
    ws_close(lfd)

main()
```

Every call returns an `int`: `r >= 0` is success, `r < 0` is an error code. Real programs check each result.

## Imports

| Import | Gives | Page |
|---|---|---|
| `ws_sock` | the whole socket API: connect, listen, send, receive, `WsPoller`, error codes | [TCP sockets](winsock/docs/tcp.md), [Polling](winsock/docs/polling.md), [Errors](winsock/docs/errors.md) |
| `adb_transport` | requests and replies to a local ADB server | [ADB transport](winsock/docs/adb.md) |
| `winsock` | short entry with only `WsPoller`, `ws_connect`, `ws_listen`, `ws_close`, `adb_connect` | [Getting started](winsock/docs/getting-started.md) |

Full index: [winsock/docs/README.md](winsock/docs/README.md). Licence: [MIT](winsock/LICENSE-MIT) or [Apache-2.0](winsock/LICENSE-APACHE).
