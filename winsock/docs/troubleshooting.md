# Troubleshooting

## ``module `winsock` has no top-level name ...``

`winsock` re-exports only `WsPoller`, `ws_connect`, `ws_listen`, `ws_close` and `adb_connect`. Import the rest from `ws_sock` or `adb_transport`.

## A refused connection takes about 2 seconds

Windows retries a connect to a closed port, even on loopback. The test run measures about 2 s. With a shorter timeout the call returns `-WSAETIMEDOUT` instead of `-WSAECONNREFUSED`.

## Other machines cannot connect to my server

`ws_listen` binds `127.0.0.1` only. Use `ws_listen_on("0.0.0.0", port, backlog)`. Windows Firewall may also ask for permission.

## A conflict with my own `@extern` declaration

All top-level names of a Tigr program share one namespace, and an `@extern` function carries the C symbol's name. If your program also declares a Winsock function that `ws_sock` declares (`send`, `recv`, `socket`, `connect`, `select` and so on), use the same signature, and do not reuse those names for your own functions.

## Dependency not found when building from a source checkout

Add the module folders to the search path: see [Build and test](developers/build.md).
