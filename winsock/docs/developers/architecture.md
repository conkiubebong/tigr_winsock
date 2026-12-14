# Architecture

| File | Role |
|---|---|
| `winsock/__init__.tg` | Short public entry. |
| `winsock/tcp/ws_sock.tg` | Externs, sockets, I/O, errors, `WsPoller`. |
| `winsock/adb/adb_transport.tg` | ADB requests and the TCP listener table check. |
| `ws_sock.tg`, `adb_transport.tg` | Public import names that re-export the two files above. |

`ws_send_some` and `ws_recv_some` pass one process-wide native block of `WS_IO_CHUNK` (64 KiB) to `send` and `recv` by address and copy only the bytes moved, so a call does not allocate.

`ws_connect` waits with `select`, because Windows reports a failed non-blocking connect in `exceptfds`, and then reads `SO_ERROR`. The other waits use `WSAPoll`.

## Structure layouts (x64)

The structures are filled by hand in byte buffers.

| Structure | Size | Fields (offset) |
|---|---|---|
| `WSADATA` | 408 (512 allocated) | `wVersion` u16 @0, `wHighVersion` u16 @2, `iMaxSockets` u16 @4, `iMaxUdpDg` u16 @6, `lpVendorInfo` @8, `szDescription[257]` @16, `szSystemStatus[129]` @273 |
| `sockaddr_in` | 16 | `sin_family` u16 LE @0, `sin_port` u16 BE @2, `sin_addr` network order @4, `sin_zero[8]` @8 |
| `WSAPOLLFD` | 16 | `fd` u64 @0, `events` i16 @8, `revents` i16 @10, padding @12 |
| `fd_set` | 520 | `fd_count` u32 @0, padding @4, `fd_array[64]` @8 |
| `timeval` | 8 | `tv_sec` i32, `tv_usec` i32 |
| `ADDRINFOA` | 48 | `ai_flags` @0, `ai_family` @4, `ai_socktype` @8, `ai_protocol` @12, `ai_addrlen` @16, `ai_canonname` @24, `ai_addr` @32, `ai_next` @40 |
| `MIB_TCPTABLE` | 4 + 20 per row | `dwNumEntries` @0; rows from @4: `dwState` @0, `dwLocalAddr` @4, `dwLocalPort` @8, `dwRemoteAddr` @12, `dwRemotePort` @16 |

Extern signatures follow the Windows headers: `SOCKET` is `int` (64-bit), C `int` and `long` are `i32`, `u_long`, `ULONG` and `DWORD` are `u32`, `WORD` is `u16`. `FIONBIO` (0x8004667E) is passed as the 32 bits of a `long` through a `u32` parameter.
