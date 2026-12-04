<#
  Samsung Galaxy A14 5G (SM-A146B) - Environment Setup (Odin, ADB, Fastboot, Magisk)
#>
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "[..] Requesting Administrator privileges..." -ForegroundColor Yellow
    Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
Set-Location $Root

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " Samsung Galaxy A14 (SM-A146B) - Environment Setup" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

$Tools = Join-Path $Root 'tools'
New-Item -ItemType Directory -Path $Tools -Force | Out-Null

# Download Magisk APK
$MagiskApk = Join-Path $Root 'phone_backup\Magisk.apk'
$MagiskUrl = 'https://github.com/topjohnwu/Magisk/releases/download/v31.1/Magisk-v31.1.apk'
Write-Host "[1/2] Downloading Magisk v31.1 APK..." -ForegroundColor Yellow
try {
    Invoke-WebRequest -UseBasicParsing -Uri $MagiskUrl -OutFile $MagiskApk
    Write-Host "  ✓ Magisk APK downloaded successfully." -ForegroundColor Green
} catch {
    Write-Host "  ⚠️ Could not download Magisk APK automatically. Please place Magisk.apk in phone_backup\" -ForegroundColor Yellow
}

Write-Host "[2/2] Setup complete!" -ForegroundColor Green
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host " 1. Download official firmware for SM-A146B INS using Frija or SamFirm."
Write-Host " 2. Extract AP tar, extract boot.img, and patch it in Magisk app."
Write-Host " 3. Flash patched AP tar via Odin."
Write-Host "==========================================================" -ForegroundColor Cyan
