# Platform support and limits

| Platform | Status |
|---|---|
| Windows x64 | Supported and tested. |
| Linux, Android, others | Not supported: the module calls `ws2_32.dll` and `iphlpapi.dll`. |

For code that must also run on Linux, or that needs IPv6 or UDP, use `tigr_net`.

## Limits

- IPv4 and TCP only. No IPv6, UDP or TLS.
- No wrappers for `SO_REUSEADDR`, keep-alive or buffer sizes. `ws_sock` exports the raw `setsockopt`.
- Single-threaded. All calls share one native I/O block and one byte counter, so use the module from one thread. `WsPoller` is the way to serve several connections.
- `WsPoller.wait` is linear in the number of registered sockets.
- One `ws_send_some` or `ws_recv_some` call moves at most 65536 bytes.
