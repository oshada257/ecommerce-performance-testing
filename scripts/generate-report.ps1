param(
 [Parameter(Mandatory=$true)][ValidateSet('smoke','load','stress','spike','endurance')][string]$Profile,
 [Parameter(Mandatory=$true)][string]$Jtl
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$jmeter = if ($env:JMETER_HOME) { Join-Path $env:JMETER_HOME 'bin\jmeter.bat' } else { 'jmeter' }
$report = Join-Path $root "reports\$Profile"
New-Item -ItemType Directory -Force -Path $report | Out-Null
& $jmeter -g $Jtl -o $report
if ($LASTEXITCODE -ne 0) { throw "JMeter report generation exited with code $LASTEXITCODE" }
Write-Host "HTML report: $report\index.html"
