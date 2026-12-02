#Requires -RunAsAdministrator
param(
    [Parameter(Mandatory = $false)]
    [string]$BackupDir
)

$ErrorActionPreference = "Continue"

if ($BackupDir -and (Test-Path $BackupDir)) {
    Get-ChildItem -Path $BackupDir -Filter "*.reg" | ForEach-Object {
        Write-Host "[INFO] Restaurando $($_.Name)..."
        reg import $_.FullName
    }
} else {
    Write-Host "[INFO] BackupDir nao informado; restaurando padroes de energia/BCD/MMCSS."
}

# Restaurar plano Equilibrado e padroes de BCD/MMCSS/NTFS
powercfg /setactive 381b4222-f694-41f0-9685-ff5bb260df2e
bcdedit /deletevalue useplatformtick 2>$null
bcdedit /deletevalue disabledynamictick 2>$null

$sysProf = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
New-ItemProperty -Path $sysProf -Name "NetworkThrottlingIndex" -Value 10 -PropertyType DWord -Force | Out-Null
New-ItemProperty -Path $sysProf -Name "SystemResponsiveness" -Value 20 -PropertyType DWord -Force | Out-Null

Write-Host "[OK] Rollback concluido. Reinicie o Windows para efetivar todas as chaves."
