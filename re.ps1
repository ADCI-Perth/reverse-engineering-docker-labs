# Windows launcher (PowerShell 5.1+).
# Usage: .\re.ps1 pull | run-week 1 | stop-week 1 | stop-all | clean-all | check-setup | re
param(
  [Parameter(Position = 0)][string]$Command = 'help',
  [Parameter(Position = 1)][string]$Week = ''
)
$root = $PSScriptRoot
$tag = if ($env:RE_TAG) { $env:RE_TAG } else { 'latest' }
$images = 're-base', 're-ghidra'
# Third-party images used by some weeks (pinned versions; keep in step with the Makefile and labs).
$extraImages = @('ghcr.io/gchq/cyberchef:11.7.0')

function Get-WeekName($w) {
  if ($w -notmatch '^\d{1,2}$') { Write-Host 'Give a week number, e.g. 1 or 01.'; exit 2 }
  return ('week{0:D2}' -f [int]$w)
}
function Get-WeekDir($name) {
  $d = Join-Path $root "labs\$name"
  if (-not (Test-Path (Join-Path $d 'docker-compose.yaml'))) { Write-Host "No lab found for $name."; exit 2 }
  return $d
}

switch ($Command) {
  'pull' {
    foreach ($i in $images) {
      docker pull "ghcr.io/adci-perth/${i}:$tag"
      if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
    foreach ($x in $extraImages) {
      docker pull $x
      if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
  }
  'build-base'   { docker build -t "ghcr.io/adci-perth/re-base:$tag" (Join-Path $root 'images\re-base'); exit $LASTEXITCODE }
  'build-ghidra' { docker build -t "ghcr.io/adci-perth/re-ghidra:$tag" (Join-Path $root 'images\re-ghidra'); exit $LASTEXITCODE }
  'run-week' {
    $name = Get-WeekName $Week
    $dir = Get-WeekDir $name
    Push-Location $dir
    docker compose up -d
    $rc = $LASTEXITCODE
    Pop-Location
    if ($rc -ne 0) { exit $rc }
    Write-Host ''
    Write-Host "$name is running. Next steps:"
    Write-Host "  docker exec -it $name-workbench bash"
    $compose = Get-Content (Join-Path $dir 'docker-compose.yaml') -Raw
    if ($compose -match '127\.0\.0\.1:3070') { Write-Host '  Open http://localhost:3070 for Ghidra' }
    if ($compose -match '127\.0\.0\.1:3071') { Write-Host '  Open http://localhost:3071 for CyberChef' }
  }
  'stop-week' {
    $name = Get-WeekName $Week
    $dir = Get-WeekDir $name
    Push-Location $dir
    docker compose down
    $rc = $LASTEXITCODE
    Pop-Location
    exit $rc
  }
  'stop-all' {
    Get-ChildItem (Join-Path $root 'labs') -Directory | ForEach-Object {
      if (Test-Path (Join-Path $_.FullName 'docker-compose.yaml')) {
        Push-Location $_.FullName; docker compose down; Pop-Location
      }
    }
  }
  'clean-all' {
    Get-ChildItem (Join-Path $root 'labs') -Directory | ForEach-Object {
      if (Test-Path (Join-Path $_.FullName 'docker-compose.yaml')) {
        Push-Location $_.FullName; docker compose down -v; Pop-Location
      }
    }
    docker volume rm cyb307_ghidra_config 2>$null | Out-Null
    Write-Host 'Containers and the saved Ghidra settings are removed. Your files in workspace\ are untouched.'
  }
  'check-setup' { & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $root 'scripts\check-setup.ps1'); exit $LASTEXITCODE }
  're' {
    $name = 'week01'
    if ($Week) { $name = Get-WeekName $Week }
    docker exec -it "$name-workbench" bash
    exit $LASTEXITCODE
  }
  default {
    Write-Host 'Usage: .\re.ps1 pull | build-base | build-ghidra | run-week <n> | stop-week <n> | stop-all | clean-all | check-setup | re [n]'
  }
}
