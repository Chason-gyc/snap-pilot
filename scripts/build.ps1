$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$compiler = Join-Path $env:WINDIR 'Microsoft.NET/Framework64/v4.0.30319/csc.exe'
if (-not (Test-Path -LiteralPath $compiler)) { throw '.NET Framework 4 compiler was not found.' }
$outputDir = Join-Path $projectRoot 'dist'
$iconPath = Join-Path $projectRoot 'assets/SnapPilot.ico'
if (-not (Test-Path -LiteralPath $iconPath)) { throw "Application icon was not found: $iconPath" }
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null
& $compiler /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 "/win32icon:$iconPath" /reference:System.Windows.Forms.dll /reference:System.Drawing.dll "/out:$outputDir/SnapPilot.exe" (Join-Path $projectRoot 'src/Program.cs')
if ($LASTEXITCODE -ne 0) { throw 'Build failed.' }
Write-Output "Built: $outputDir/SnapPilot.exe"
