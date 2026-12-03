$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$jmeter = if ($env:JMETER_HOME) { Join-Path $env:JMETER_HOME 'bin\jmeter.bat' } else { 'jmeter' }
$plan = Join-Path $root 'test-plans\stress-test.jmx'
$outDir = Join-Path $root 'results\stress'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$jtl = Join-Path $outDir "$stamp.jtl"
& $jmeter -n -t $plan -q (Join-Path $root 'config\environment.properties') -q (Join-Path $root 'config\user.properties') -l $jtl
if ($LASTEXITCODE -ne 0) { throw "JMeter exited with code $LASTEXITCODE" }
Write-Host "Results: $jtl"
