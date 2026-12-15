# Module map

Generated from the current .tg source tree for **tigr_winsock**.

- Distribution: `tigr_winsock`. Import names: `winsock`, `ws_sock`, `adb_transport`.

## Capabilities

Install with `daomai install tigr_winsock`. Imports: `winsock`, `ws_sock`, `adb_transport`. Depends on `tigr_bytesutil` and `tigr_adb`. Uses Windows Winsock. Verified targets: Windows x64 native. See the [documentation](docs/README.md).

| Task | Public API | Source owner |
| --- | --- | --- |
| Connect or listen on nonblocking TCP sockets and transfer bytes before deadlines | `ws_connect`, `ws_listen`, `ws_accept`, `ws_send_all`, `ws_recv_exact` | `winsock/tcp/ws_sock.tg` |
| Wait on several sockets with Winsock polling | `WsPoller` | `winsock/tcp/ws_sock.tg` |
| Send framed requests and read ADB host command replies | `adb_connect`, `adb_host_query`, `adb_request`, `AdbReply` | `winsock/adb/adb_transport.tg` |

The socket wrapper supports IPv4 TCP and single-threaded polling. Its ADB helpers connect to a local host service.

Direct imports of this module's sources: `mem` and `time` (compiler built-ins). The ADB part (`winsock/adb/adb_transport.tg`) depends on `tigr_adb` (`hostproto`), which uses `tigr_bytesutil`.

## Source ownership

- `tests/adb_live_check.tg`
- `tests/bench_io.tg`
- `winsock/adb/adb_transport.tg`
- `tests/test_adb_transport.tg`
- `tests/test_basic.tg`
- `tests/test_echo_large.tg`
- `tests/test_many.tg`
- `winsock/tcp/ws_sock.tg`
- `tests/ws_testkit.tg`

- `winsock/__init__.tg`
- `ws_sock.tg`
- `adb_transport.tg`

## Public API

- `winsock/adb/adb_transport.tg` — `adb_connect(port: int, timeout_ms: int)`
- `winsock/adb/adb_transport.tg` — `adb_count_lines(text: str)`
- `winsock/adb/adb_transport.tg` — `adb_err_name(r: int)`
- `winsock/adb/adb_transport.tg` — `adb_host_query(fd: int, cmd: str, deadline_ms: int)`
- `winsock/adb/adb_transport.tg` — `adb_read_ascii(fd: int, n: int, deadline_ms: int)`
- `winsock/adb/adb_transport.tg` — `adb_read_hex4_text(fd: int, deadline_ms: int)`
- `winsock/adb/adb_transport.tg` — `adb_read_status(fd: int, deadline_ms: int)`
- `winsock/adb/adb_transport.tg` — `adb_request(fd: int, cmd: str, deadline_ms: int)`
- `winsock/adb/adb_transport.tg` — `adb_send_request(fd: int, cmd: str, deadline_ms: int)`
- `winsock/adb/adb_transport.tg` — `adb_tcp_listening(port: int)`
- `winsock/adb/adb_transport.tg` — `GetExtendedTcpTable(table: list[u8], size: list[u32], order: i32, af: u32, table_class: i32, reserved: u32)`
- `tests/test_adb_transport.tg` — `server_read_request(sfd: int)`
- `tests/test_echo_large.tg` — `chunk_at(k: int)`
- `tests/test_many.tg` — `index_in(xs: list[int], v: int)`
- `winsock/tcp/ws_sock.tg` — `accept(s: int, addr: int, addrlen: int)`
- `winsock/tcp/ws_sock.tg` — `add(self, fd: int, flags: int)`
- `winsock/tcp/ws_sock.tg` — `bind(s: int, name: list[u8], namelen: i32)`
- `winsock/tcp/ws_sock.tg` — `closesocket(s: int)`
- `winsock/tcp/ws_sock.tg` — `connect(s: int, name: list[u8], namelen: i32)`
- `winsock/tcp/ws_sock.tg` — `count(self)`
- `winsock/tcp/ws_sock.tg` — `freeaddrinfo(ai: int)`
- `winsock/tcp/ws_sock.tg` — `getaddrinfo(node: list[u8], service: int, hints: list[u8], res: list[int])`
- `winsock/tcp/ws_sock.tg` — `getsockname(s: int, name: list[u8], namelen: list[i32])`
- `winsock/tcp/ws_sock.tg` — `getsockopt(s: int, level: i32, optname: i32, optval: list[u8], optlen: list[i32])`
- `winsock/tcp/ws_sock.tg` — `index_of(self, fd: int)`
- `winsock/tcp/ws_sock.tg` — `ioctlsocket(s: int, cmd: u32, argp: list[u32])`
- `winsock/tcp/ws_sock.tg` — `listen(s: int, backlog: i32)`
- `winsock/tcp/ws_sock.tg` — `recv(s: int, buf: list[u8], n: i32, flags: i32)`
- `winsock/tcp/ws_sock.tg` — `remove(self, fd: int)`
- `winsock/tcp/ws_sock.tg` — `select(nfds: i32, readfds: list[u8], writefds: list[u8], exceptfds: list[u8], timeout: list[i32])`
- `winsock/tcp/ws_sock.tg` — `send(s: int, buf: list[u8], n: i32, flags: i32)`
- `winsock/tcp/ws_sock.tg` — `set(self, fd: int, flags: int)`
- `winsock/tcp/ws_sock.tg` — `setsockopt(s: int, level: i32, optname: i32, optval: list[u8], optlen: i32)`
- `winsock/tcp/ws_sock.tg` — `shutdown(s: int, how: i32)`
- `winsock/tcp/ws_sock.tg` — `socket(af: i32, kind: i32, protocol: i32)`
- `winsock/tcp/ws_sock.tg` — `wait(self, timeout_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_accept(lfd: int, timeout_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_cleanup()`
- `winsock/tcp/ws_sock.tg` — `ws_close(fd: int)`
- `winsock/tcp/ws_sock.tg` — `ws_connect(host: str, port: int, timeout_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_deadline(timeout_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_err_name(r: int)`
- `winsock/tcp/ws_sock.tg` — `ws_error(r: int)`
- `winsock/tcp/ws_sock.tg` — `ws_get_nodelay(fd: int)`
- `winsock/tcp/ws_sock.tg` — `ws_init()`
- `winsock/tcp/ws_sock.tg` — `ws_ipv4_text(addr: int)`
- `winsock/tcp/ws_sock.tg` — `ws_is_timeout(r: int)`
- `winsock/tcp/ws_sock.tg` — `ws_last_count()`
- `winsock/tcp/ws_sock.tg` — `ws_listen_on(host: str, port: int, backlog: int)`
- `winsock/tcp/ws_sock.tg` — `ws_listen(port: int)`
- `winsock/tcp/ws_sock.tg` — `ws_local_port(fd: int)`
- `winsock/tcp/ws_sock.tg` — `ws_now_ms()`
- `winsock/tcp/ws_sock.tg` — `ws_parse_ipv4(text: str)`
- `winsock/tcp/ws_sock.tg` — `ws_recv_exact(fd: int, buf: bytearray, off: int, n: int, deadline_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_recv_some(fd: int, buf: bytearray, off: int, cap: int, timeout_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_remaining(deadline_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_resolve_ipv4(host: str)`
- `winsock/tcp/ws_sock.tg` — `ws_send_all(fd: int, buf: bytearray, off: int, n: int, deadline_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_send_some(fd: int, buf: bytearray, off: int, n: int)`
- `winsock/tcp/ws_sock.tg` — `ws_send_text(fd: int, text: str, deadline_ms: int)`
- `winsock/tcp/ws_sock.tg` — `ws_set_nodelay(fd: int, on: bool)`
- `winsock/tcp/ws_sock.tg` — `ws_set_nonblocking(fd: int, on: bool)`
- `winsock/tcp/ws_sock.tg` — `ws_shutdown(fd: int, how: int)`
- `winsock/tcp/ws_sock.tg` — `ws_so_error(fd: int)`
- `winsock/tcp/ws_sock.tg` — `ws_sockaddr_in(addr: int, port: int)`
- `winsock/tcp/ws_sock.tg` — `ws_wait(fd: int, events: int, timeout_ms: int)`
- `winsock/tcp/ws_sock.tg` — `WSACleanup()`
- `winsock/tcp/ws_sock.tg` — `WSAGetLastError()`
- `winsock/tcp/ws_sock.tg` — `WSAPoll(fds: list[u8], nfds: u32, timeout: i32)`
- `winsock/tcp/ws_sock.tg` — `WSAStartup(version: u16, data: list[u8])`
- `tests/ws_testkit.tg` — `wt_check_eq(got: int, want: int, what: str)`
- `tests/ws_testkit.tg` — `wt_check(ok: bool, what: str)`
- `tests/ws_testkit.tg` — `wt_finish(name: str)`
- `tests/ws_testkit.tg` — `wt_pattern(buf: bytearray, seed: int)`
- `tests/ws_testkit.tg` — `wt_same_at(a: bytearray, aoff: int, b: bytearray, boff: int, n: int)`
- `tests/ws_testkit.tg` — `wt_same(a: bytearray, b: bytearray, n: int)`

## Package entry points

- `winsock` → `winsock/__init__.tg`
- `ws_sock` → `ws_sock.tg`
- `adb_transport` → `adb_transport.tg`

## Dependencies

- `tests/adb_live_check.tg` → `adb_transport`
- `tests/adb_live_check.tg` → `hostproto`
- `tests/adb_live_check.tg` → `sys`
- `tests/adb_live_check.tg` → `ws_sock`
- `winsock/adb/adb_transport.tg` → `hostproto`
- `winsock/adb/adb_transport.tg` → `mem`
- `winsock/adb/adb_transport.tg` → `ws_sock`
- `tests/test_adb_transport.tg` → `adb_transport`
- `tests/test_adb_transport.tg` → `bytesutil`
- `tests/test_adb_transport.tg` → `hostproto`
- `tests/test_adb_transport.tg` → `ws_sock`
- `tests/test_adb_transport.tg` → `ws_testkit`
- `tests/test_basic.tg` → `ws_sock`
- `tests/test_basic.tg` → `ws_testkit`
- `tests/test_echo_large.tg` → `ws_sock`
- `tests/test_echo_large.tg` → `ws_testkit`
- `tests/test_many.tg` → `ws_sock`
- `tests/test_many.tg` → `ws_testkit`
- `winsock/tcp/ws_sock.tg` → `mem`
- `winsock/tcp/ws_sock.tg` → `time`
- `tests/ws_testkit.tg` → `sys`
- `ws_sock.tg` → `winsock.tcp.ws_sock`
- `adb_transport.tg` → `ws_sock`
- `adb_transport.tg` → `hostproto`
- `adb_transport.tg` → `winsock.adb.adb_transport`
- `winsock/__init__.tg` → `winsock.tcp.ws_sock`
- `winsock/__init__.tg` → `winsock.adb.adb_transport`

## Documentation and tests

- `winsock/docs/`: user documentation; [index](docs/README.md).
- `tests/`: run `tests/run_tests.ps1` (see [build and test](docs/developers/build.md)).
