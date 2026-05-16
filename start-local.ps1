$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$nodeRoot = "C:\agent4\tools\node-v20.19.5-win-x64"
$npmCmd = Join-Path $nodeRoot "npm.cmd"

if (-not (Test-Path $npmCmd)) {
  Write-Error "Cannot find npm at $npmCmd"
}

Set-Location $projectRoot

Write-Host ""
Write-Host "Quantum Cathedral local server" -ForegroundColor Cyan
Write-Host "Project: $projectRoot"
Write-Host "URL: http://127.0.0.1:3000"
Write-Host ""
Write-Host "Press Ctrl+C to stop the server." -ForegroundColor Yellow
Write-Host ""

& $npmCmd run dev
