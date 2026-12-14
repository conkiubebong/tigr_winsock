# ADB transport

`adb_transport` speaks the ADB host protocol to a server that is already running, on `127.0.0.1` (usually port 5037). It does not start a server or run `adb.exe`. A request is four hex digits of length followed by the command; the reply is `OKAY` or `FAIL`.

## Ask the server its version

This program sends one read-only query. It prints a message and stops if no server is listening.

```tigr
from adb_transport import AdbReply, adb_tcp_listening, adb_connect, adb_host_query, adb_err_name
from ws_sock import ws_deadline, ws_close
from hostproto import adb_version_of

def main() -> None:
    if adb_tcp_listening(5037) != 1:
        print("no ADB server on port 5037")
        return
    fd: int = adb_connect(5037, 5000)
    if fd < 0:
        print("connect: " + adb_err_name(fd))
        return
    rep: AdbReply = adb_host_query(fd, "host:version", ws_deadline(3000))
    if rep.rc >= 0 and rep.okay:
        print("server version " + str(adb_version_of(rep.text)))
    else:
        print("query failed: " + adb_err_name(rep.rc) + " " + rep.text)
    ws_close(fd)

main()
```

The server closes the connection after a host query, so open a new one for the next query.

## Replies

`AdbReply` has three fields:

| Field | Meaning |
|---|---|
| `rc` | `< 0`: transport or protocol error. `>= 0`: the exchange worked. |
| `okay` | `True` for `OKAY`, `False` for `FAIL` (or an error). |
| `text` | The payload of a host query, or the server's `FAIL` message. |

A `FAIL` answer is reported as `rc >= 0` with `okay == False`.

## Functions

| Function | Use |
|---|---|
| `adb_connect(port, timeout_ms) -> int` | Connect to `127.0.0.1:port` and set `TCP_NODELAY`. Socket or `-code`. |
| `adb_host_query(fd, cmd, deadline_ms) -> AdbReply` | A query whose `OKAY` is followed by a length-prefixed text (`host:version`, `host:devices-l`). `rc` is the text length. |
| `adb_request(fd, cmd, deadline_ms) -> AdbReply` | A request whose `OKAY` has no payload. |
| `adb_send_request(fd, cmd, deadline_ms) -> int` | Send one framed request. Bytes or `-code`. |
| `adb_read_status(fd, deadline_ms) -> int` | 1 for `OKAY`, 0 for `FAIL`, or `-code` (`-ADB_E_PROTOCOL` for anything else). |
| `adb_read_hex4_text(fd, deadline_ms) -> AdbReply` | Read four hex digits of length, then the text. |
| `adb_read_ascii(fd, n, deadline_ms) -> AdbReply` | Read exactly `n` bytes as text. |
| `adb_count_lines(text) -> int` | Number of non-blank lines, which is the device count of a `host:devices` payload. |
| `adb_tcp_listening(port) -> int` | 1 if something listens on `port` on `0.0.0.0` or `127.0.0.1`, 0 if not, `-code` on failure. Reads the system TCP table and opens no socket. |
| `adb_err_name(r) -> str` | `ws_err_name`, plus `ADB_PROTOCOL` and `ADB_FAIL`. |

Close connections with `ws_close` from `ws_sock`.

## Talking to a device

For a device service, call `adb_request(fd, "host:transport-id:<id>", deadline)` and then `adb_request(fd, "<service>", deadline)` on the same connection. After the second `OKAY` the socket is a raw byte stream: use `ws_recv_some` and `ws_send_all`. The tests cover the framing of the transport request against a fake server, not a real device service.

The framing functions come from `hostproto` in `tigr-adb`.
