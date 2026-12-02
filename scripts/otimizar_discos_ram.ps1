#Requires -RunAsAdministrator
$ErrorActionPreference = "Continue"

$repoRoot = Split-Path -Parent $PSScriptRoot
$ts = Get-Date -Format "yyyyMMdd_HHmmss"
$bakDir = Join-Path $repoRoot "backups\discos_ram_$ts"
New-Item -ItemType Directory -Force -Path $bakDir | Out-Null

$memReg = "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management"
reg export "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" (Join-Path $bakDir "memory_management.reg") /y | Out-Null

# 1. Memoria RAM (16 GB DDR4-3200)
New-ItemProperty -Path $memReg -Name "DisablePagingExecutive" -Value 1 -PropertyType DWord -Force | Out-Null
New-ItemProperty -Path $memReg -Name "LargeSystemCache" -Value 0 -PropertyType DWord -Force | Out-Null

# 2. NTFS & TRIM
fsutil behavior set DisableDeleteNotify 0
fsutil behavior set disablelastaccess 1
fsutil behavior set disable8dot3 1

# 3. ReTrim apenas em SSDs
Get-Partition | Where-Object { $_.DriveLetter } | ForEach-Object {
    $phys = Get-PhysicalDisk | Where-Object { $_.DeviceId -eq $_.DiskNumber } | Select-Object -First 1
    if ($phys -and $phys.MediaType -eq "SSD") {
        Optimize-Volume -DriveLetter $_.DriveLetter -ReTrim -Verbose
    }
}

Write-Host "[OK] Memoria e SSDs otimizados. Backup em: $bakDir"
