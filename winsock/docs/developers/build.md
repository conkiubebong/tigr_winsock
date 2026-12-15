# Build and test

Building from a source checkout needs `tigr_bytesutil` and `tigr_adb`, either installed or given as source folders with `--path`:

```
daomai build app.tg --path <tigr_winsock> --path <tigr_adb> --path <tigr_bytesutil> -o app.exe
```

## Tests

Run from the repository root in PowerShell:

```
powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 -Daomai daomai.exe -BytesutilDir <tigr_bytesutil> -AdbDir <tigr_adb>
```

It builds and runs four programs against loopback sockets on ports the system picks: basics, 50 connections, a 6 MiB echo, and the ADB functions against a fake server inside the test.

Two programs are run by hand:

- `tests/adb_live_check.tg` queries a real ADB server, only if one is already listening on port 5037. It sends `host:version` and `host:devices-l` and prints the version and the number of devices, not serial numbers.
- `tests/bench_io.tg` measures loopback throughput. It is not a pass or fail test.
