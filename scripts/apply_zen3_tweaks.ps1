#Requires -RunAsAdministrator
$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$ts = Get-Date -Format "yyyyMMdd_HHmmss"
$bakDir = Join-Path $repoRoot "backups\zen3_cpu_$ts"
New-Item -ItemType Directory -Force -Path $bakDir | Out-Null

# Backup de registro
reg export "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" (Join-Path $bakDir "priority_control.reg") /y | Out-Null

# 1. Plano Desempenho Maximo + Core Parking 0%
$dup = powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 2>&1 | Out-String
if ($dup -match "([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})") {
    powercfg /setactive $Matches[1]
}
powercfg -attributes SUB_PROCESSOR CPMINCORES -ATTRIB_HIDE 2>$null
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR CPMINCORES 100
powercfg -setdcvalueindex SCHEME_CURRENT SUB_PROCESSOR CPMINCORES 100
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMIN 100
powercfg -setdcvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMIN 100
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMAX 100
powercfg -setdcvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMAX 100
powercfg /setactive SCHEME_CURRENT

# 2. Scheduler Win32PrioritySeparation = 38 (0x26)
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl" -Name "Win32PrioritySeparation" -Value 38 -PropertyType DWord -Force | Out-Null

# 3. TSC nativo (sem HPET forcado) e tick fixo
$bcd = bcdedit /enum "{current}" 2>&1 | Out-String
if ($bcd -match "useplatformclock\s+Yes") {
    bcdedit /deletevalue useplatformclock | Out-Null
}
bcdedit /set useplatformtick yes | Out-Null
bcdedit /set disabledynamictick yes | Out-Null

Write-Host "[OK] Tweaks Zen 3 aplicados. Backup em: $bakDir (reinicie o Windows)."
