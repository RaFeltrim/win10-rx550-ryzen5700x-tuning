#Requires -RunAsAdministrator
$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$ts = Get-Date -Format "yyyyMMdd_HHmmss"
$bakDir = Join-Path $repoRoot "backups\rx550_gpu_$ts"
New-Item -ItemType Directory -Force -Path $bakDir | Out-Null

# 1. Desativar MPO (OverlayTestMode = 5)
$dwmReg = "HKLM:\SOFTWARE\Microsoft\Windows\Dwm"
reg export "HKLM\SOFTWARE\Microsoft\Windows\Dwm" (Join-Path $bakDir "dwm.reg") /y | Out-Null
New-ItemProperty -Path $dwmReg -Name "OverlayTestMode" -Value 5 -PropertyType DWord -Force | Out-Null

# 2. Detectar subchave da RX 550 / Polaris e desativar ULPS (EnableUlps = 0)
$gpuClass = "HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}"
$rxKey = Get-ChildItem $gpuClass -ErrorAction SilentlyContinue | Where-Object {
    $_.PSChildName -match "^\d{4}$" -and (Get-ItemProperty $_.PSPath -Name DriverDesc -ErrorAction SilentlyContinue).DriverDesc -match "RX 550|Polaris|Radeon"
} | Select-Object -First 1

if (-not $rxKey) {
    throw "Subchave da GPU AMD RX 550 nao encontrada em $gpuClass."
}

reg export ($rxKey.Name -replace "^HKEY_LOCAL_MACHINE", "HKLM") (Join-Path $bakDir "gpu_class_$($rxKey.PSChildName).reg") /y | Out-Null
New-ItemProperty -Path $rxKey.PSPath -Name "EnableUlps" -Value 0 -PropertyType DWord -Force | Out-Null

Write-Host "[OK] MPO=5 e EnableUlps=0 aplicados em $($rxKey.PSChildName). Backup em: $bakDir (reinicie o Windows)."
