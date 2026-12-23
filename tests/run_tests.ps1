# Runs every test of tigr_winsock (Windows x64 native builds against real loopback sockets).
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 -Daomai path\to\daomai.exe `
#       -BytesutilDir E:\github\tigr_bytesutil -AdbDir E:\github\tigr_adb
# The ADB transport test needs the sources of tigr_bytesutil and tigr_adb (sibling checkouts by default).
param([string]$Daomai = $(if ($env:DAOMAI) { $env:DAOMAI } else { 'daomai' }), [string]$BytesutilDir = '', [string]$AdbDir = '')
$root = Split-Path -Parent $PSScriptRoot
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('tigr_winsock-tests-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force $tmp | Out-Null
Set-Location $root
# Test-only dependencies that update.json does not list: use the sibling checkout, else fetch the released tag.
foreach ($dep in @(@{ Name = 'tigr_bytesutil'; Tag = 'v0.2.1' })) {
    $sibling = Join-Path (Split-Path -Parent $root) $dep.Name
    if (-not (Test-Path $sibling)) {
        git clone --quiet --depth 1 --branch $dep.Tag "https://github.com/conkiubebong/$($dep.Name).git" $sibling
        if ($LASTEXITCODE -ne 0) { Write-Host "cannot fetch $($dep.Name) $($dep.Tag)"; exit 1 }
    }
}
if ($BytesutilDir -eq '') { $BytesutilDir = Join-Path (Split-Path -Parent $root) 'tigr_bytesutil' }
if ($AdbDir -eq '') { $AdbDir = Join-Path (Split-Path -Parent $root) 'tigr_adb' }
$paths = @('--path', $root, '--path', "$root\tests")
foreach ($d in @($BytesutilDir, $AdbDir)) {
    if ($d -ne '') {
        $paths += @('--path', $d)
        Get-ChildItem $d -Recurse -Directory -Filter exports -ErrorAction SilentlyContinue | ForEach-Object { $paths += @('--path', $_.FullName) }
    }
}
$fail = 0
foreach ($t in 'test_basic', 'test_many', 'test_echo_large', 'test_adb_transport') {
    Write-Host "== $t"
    & $Daomai build "tests/$t.tg" @paths -o "$tmp\$t.exe"
    if ($LASTEXITCODE -ne 0) { $fail++; continue }
    & "$tmp\$t.exe"; if ($LASTEXITCODE -ne 0) { $fail++ }
}
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
if ($fail -gt 0) { Write-Host "FAILED: $fail"; exit 1 }
Write-Host 'ALL PASSED'