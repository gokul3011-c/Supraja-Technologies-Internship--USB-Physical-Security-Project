# PowerShell script to disable USB storage devices
Write-Host "Attempting to disable USB storage devices..." -ForegroundColor Yellow

$currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
$isAdmin = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host "ERROR: This script requires administrator privileges." -ForegroundColor Red
    exit 1
}

try {
    $registryPath = "HKLM:\SYSTEM\CurrentControlSet\Services\USBSTOR"
    Set-ItemProperty -Path $registryPath -Name "Start" -Value 4 -Type DWord -Force
    Write-Host "SUCCESS: USB storage devices have been disabled." -ForegroundColor Green
    exit 0
} catch {
    Write-Host "ERROR: Failed to disable USB storage devices." -ForegroundColor Red
    exit 1
}