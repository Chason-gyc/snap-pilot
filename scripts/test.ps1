$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'build.ps1')
$projectRoot = Split-Path -Parent $PSScriptRoot
$executable = Join-Path $projectRoot 'dist/SnapPilot.exe'
& $executable --self-test | Out-Host
if ($LASTEXITCODE -ne 0) { throw "Tests failed: $LASTEXITCODE" }
