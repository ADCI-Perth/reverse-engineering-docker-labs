# check-setup (PowerShell 5.1): one "OK ..." or "FAIL ..." line per check; exit 1 on any FAIL.
$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $PSScriptRoot
$tag = if ($env:RE_TAG) { $env:RE_TAG } else { 'latest' }
$ws = if ($env:CHECK_SETUP_WORKSPACE) { $env:CHECK_SETUP_WORKSPACE } else { Join-Path $root 'workspace' }
$limit = if ($env:CHECK_SETUP_TIMEOUT) { [int]$env:CHECK_SETUP_TIMEOUT } else { 20 }
$script:fail = 0
$imagesOk = $false
function Ok($m)  { Write-Host "OK   $m" }
function Bad($m) { Write-Host "FAIL $m"; $script:fail = 1 }

$null = docker info 2>$null
$dockerUp = ($LASTEXITCODE -eq 0)
if ($dockerUp) { Ok 'Docker is running' }
else { Bad "Docker is not reachable. Start Docker Desktop, wait until it says 'Engine running', then run check-setup again." }

if ($dockerUp) {
  $bytes = (docker info --format '{{.MemTotal}}' 2>$null | Out-String).Trim()
  if ($bytes -match '^\d+$') {
    $mib = [math]::Floor([double]$bytes / 1048576)
    if ($mib -ge 3700) { Ok "Docker memory: $mib MiB" }
    else { Bad ("Docker has {0:N1} GB; set at least 4 GB (5.5-6 GB recommended) in Docker Desktop -> Settings -> Resources, then Apply & restart. On an 8 GB laptop also set swap to 0-1 GB." -f ($mib / 1024)) }
  } else { Bad "Could not read Docker's memory setting. Set at least 4 GB (5.5-6 GB recommended) in Docker Desktop -> Settings -> Resources." }

  $missing = @()
  foreach ($i in 're-base','re-ghidra') {
    $null = docker image inspect "ghcr.io/adci-perth/${i}:$tag" 2>$null
    if ($LASTEXITCODE -ne 0) { $missing += $i }
  }
  if ($missing.Count -eq 0) { Ok 'Lab images are present'; $imagesOk = $true }
  else { Bad ("Lab images missing: " + ($missing -join ' ') + ". Run .\re.ps1 pull.") }
} else {
  Bad 'Docker memory not checked (Docker is not running).'
  Bad 'Lab images not checked (Docker is not running). Run .\re.ps1 pull once Docker is up.'
}

# Port 3070
$listening = $false
try {
  $c = New-Object System.Net.Sockets.TcpClient
  $iar = $c.BeginConnect('127.0.0.1', 3070, $null, $null)
  if ($iar.AsyncWaitHandle.WaitOne(1000) -and $c.Connected) { $listening = $true }
  $c.Close()
} catch { }
if (-not $listening) { Ok 'Port 3070 is free' }
else {
  $owner = ''
  if ($dockerUp) { $owner = (docker ps --filter publish=3070 --format '{{.Names}}' 2>$null | Select-Object -First 1) }
  if ($owner -match '^week\d\d-ghidra$') { Ok "Port 3070 is in use by ${owner}: the lab is already running" }
  else { Bad 'Port 3070 is already in use by another program. Close it (or stop its container) and try again; Ghidra needs port 3070.' }
}

# /workspace writable, bounded to 20 s
if ($dockerUp -and $imagesOk) {
  if (-not (Test-Path $ws)) { New-Item -ItemType Directory -Path $ws | Out-Null }
  $job = Start-Job -ScriptBlock {
    param($w, $t)
    docker run --rm --pull never -v "${w}:/workspace" "ghcr.io/adci-perth/re-base:$t" sh -c 'touch /workspace/.check && rm -f /workspace/.check' *> $null
    $LASTEXITCODE
  } -ArgumentList $ws, $tag
  $done = Wait-Job $job -Timeout $limit
  $code = $null
  if ($done) { $code = (Receive-Job $job | Select-Object -Last 1) }
  else { Stop-Job $job }
  Remove-Job $job -Force
  if ($done -and $code -eq 0) { Ok '/workspace is writable from the container' }
  else { Bad '/workspace is not writable from a container (or timed out). In Docker Desktop open Settings -> Resources -> File sharing and add this folder, and answer Yes to any file-sharing popup.' }
} elseif ($dockerUp) { Bad '/workspace not checked (lab images missing). Run pull first.' }
else { Bad '/workspace not checked (Docker is not running).' }

exit $script:fail
