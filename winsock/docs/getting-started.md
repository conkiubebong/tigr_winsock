# Getting started

## Install

```
daomai install tigr_winsock
```

The module depends on `tigr_adb` and `tigr_bytesutil` (used by the ADB part). The released package declares both.

## Imports

| Import | Contents |
|---|---|
| `ws_sock` | Every socket function, constant and the `WsPoller` class. |
| `adb_transport` | Every ADB function and `AdbReply`. |
| `winsock` | Only `WsPoller`, `ws_connect`, `ws_listen`, `ws_close` and `adb_connect`. |

Anything that is not in the short `winsock` list, such as `ws_send_all` or `ws_deadline`, has to be imported from `ws_sock` or `adb_transport`. `from winsock import ws_send_all` is a compile error.

## First program

This program opens a listener on a free loopback port and closes it.

```tigr
from winsock import ws_listen, ws_close

def main() -> None:
    lfd: int = ws_listen(0)
    print(lfd >= 0)          # True
    ws_close(lfd)

main()
```

Save it as `app.tg` and build it:

```
daomai build app.tg -o app.exe
app.exe
```

`WSAStartup` runs automatically when the first socket is created. `ws_init()` and `ws_cleanup()` from `ws_sock` do it explicitly.

Next: [TCP sockets](tcp.md).
