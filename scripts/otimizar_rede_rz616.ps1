#Requires -RunAsAdministrator
$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$ts = Get-Date -Format "yyyyMMdd_HHmmss"
$bakDir = Join-Path $repoRoot "backups\rz616_wifi6e_$ts"
New-Item -ItemType Directory -Force -Path $bakDir | Out-Null

$wifi = Get-NetAdapter | Where-Object {
    $_.Status -eq "Up" -and $_.InterfaceDescription -match "RZ616|Wi-Fi 6E|Wireless"
} | Select-Object -First 1

if (-not $wifi) {
    throw "Nenhum adaptador RZ616 / Wi-Fi 6E ativo encontrado."
}

$guid = $wifi.InterfaceGuid
$netClass = "HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e972-e325-11ce-bfc1-08002be10318}"
$nicKey = Get-ChildItem $netClass -ErrorAction SilentlyContinue | Where-Object {
    $_.PSChildName -match "^\d{4}$" -and (Get-ItemProperty $_.PSPath -Name NetCfgInstanceId -ErrorAction SilentlyContinue).NetCfgInstanceId -eq $guid
} | Select-Object -First 1

if (-not $nicKey) {
    throw "Subchave de classe para GUID $guid nao encontrada."
}

$tcpIfPath = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\$guid"
$sysProf = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"

# Backups .reg antes de alterar
reg export ($nicKey.Name -replace "^HKEY_LOCAL_MACHINE", "HKLM") (Join-Path $bakDir "rz616_class_$($nicKey.PSChildName).reg") /y | Out-Null
reg export "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\$guid" (Join-Path $bakDir "rz616_tcpip_interface.reg") /y | Out-Null
reg export "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" (Join-Path $bakDir "mmcss_systemprofile.reg") /y | Out-Null

# Tweaks
Disable-NetAdapterPowerManagement -Name $wifi.Name -ErrorAction SilentlyContinue
New-ItemProperty -Path $nicKey.PSPath -Name "PnPCapabilities" -Value 24 -PropertyType DWord -Force | Out-Null
New-ItemProperty -Path $tcpIfPath -Name "TcpAckFrequency" -Value 1 -PropertyType DWord -Force | Out-Null
New-ItemProperty -Path $tcpIfPath -Name "TCPNoDelay" -Value 1 -PropertyType DWord -Force | Out-Null
New-ItemProperty -Path $sysProf -Name "NetworkThrottlingIndex" -Value ([uint32]::MaxValue) -PropertyType DWord -Force | Out-Null
New-ItemProperty -Path $sysProf -Name "SystemResponsiveness" -Value 0 -PropertyType DWord -Force | Out-Null

Write-Host "[OK] RZ616 ($($wifi.Name) / $guid) otimizada. Backup em: $bakDir"
