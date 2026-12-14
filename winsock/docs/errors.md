# Errors

Socket functions return an `int`. `r >= 0` is success (a byte count, a socket or a port). `r < 0` is an error whose code is `-r`: a Winsock (WSA) number or a code of this module. Network failures do not raise or trap, so check every result.

```tigr
from ws_sock import WsError, ws_error, ws_err_name, ws_is_timeout, WSAETIMEDOUT, WSAECONNREFUSED

def main() -> None:
    print(ws_err_name(-WSAECONNREFUSED))      # WSAECONNREFUSED
    print(ws_err_name(12))                    # OK
    print(ws_is_timeout(-WSAETIMEDOUT))       # True
    e: WsError = ws_error(-10054)
    print(str(e.code) + " " + e.name)         # 10054 WSAECONNRESET

main()
```

## Codes of this module

| Constant | Value | Meaning | `ws_err_name` |
|---|---|---|---|
| `WS_E_EOF` | 1 | The peer closed before the requested bytes arrived. | `EOF` |
| `WS_E_BADADDR` | 2 | Empty host text. | `BADADDR` |

A host name that does not resolve returns the `getaddrinfo` error instead, such as `-WSAHOST_NOT_FOUND`.

The ADB functions add `ADB_E_PROTOCOL` (3) and `ADB_E_FAIL` (4), named by `adb_err_name`, not by `ws_err_name`. See [ADB transport](adb.md).

## Common WSA codes

`WSAEFAULT` 10014 (also returned for a bad buffer range), `WSAEINVAL` 10022, `WSAENOTSOCK` 10038, `WSAEADDRINUSE` 10048, `WSAECONNABORTED` 10053, `WSAECONNRESET` 10054, `WSAETIMEDOUT` 10060, `WSAECONNREFUSED` 10061. `ws_sock` exports these and more as constants. A code without a name is shown as `WSA<number>`.

## Timeouts and closing

- A timeout is `-WSAETIMEDOUT`, including a zero-timeout attempt that found nothing.
- `ws_recv_some` returning 0 is an orderly close by the peer.
