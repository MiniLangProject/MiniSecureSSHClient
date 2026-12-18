# Starts the local SSH test peer from tests\interop\paramiko_server.py and keeps
# it in the foreground so Ctrl+C stops it. Use it to try the client without a
# real server:
#
#   tools\dev-peer.ps1                       # port 2222, user tester/root, password testpass
#   tools\dev-peer.ps1 -Port 2200
#
# The client connects to 127.0.0.1 with the printed port and the password below.
# On the first connection it asks whether to trust the host key (printed here as
# a SHA256 fingerprint).
param(
  [int]$Port = 2222,
  [string]$Password = 'testpass',
  [string]$Python = 'C:\Users\nilsk\AppData\Local\Programs\Python\Python311\python.exe'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$script = Join-Path $root 'tests\interop\paramiko_server.py'

if (-not (Test-Path $script)) { throw "test peer not found: $script" }
if (-not (Test-Path $Python)) { throw "python not found: $Python" }

$env:MSSH_INTEROP_DEBUG = ''
Write-Output "starting the SSH test peer on 127.0.0.1:$Port"
Write-Output "  users:    tester, root"
Write-Output "  password: $Password"
Write-Output "  stop with Ctrl+C"
Write-Output ''

& $Python $script --port $Port --password $Password
