<#
  Samsung Galaxy A14 5G (SM-A146B) - Root Workflow Guide
#>
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " Samsung Galaxy A14 (SM-A146B) - Root & Odin Workflow" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "1. Unlock Bootloader:" -ForegroundColor Yellow
Write-Host "   - Enable Developer Options (Tap Build Number 7 times)." -ForegroundColor Gray
Write-Host "   - Enable 'OEM Unlocking' in Developer Options." -ForegroundColor Gray
Write-Host "   - Power off phone, hold Vol Up + Vol Down, connect USB cable to PC." -ForegroundColor Gray
Write-Host "   - Long press Vol Up to enter Download Mode / Unlock Bootloader." -ForegroundColor Gray
Write-Host "2. Prepare Patched AP Firmware:" -ForegroundColor Yellow
Write-Host "   - Download stock firmware for SM-A146B using Frija." -ForegroundColor Gray
Write-Host "   - Extract AP_...tar.md5 to get boot.img (and vbmeta.img)." -ForegroundColor Gray
Write-Host "   - Copy boot.img to phone via ADB/MTP, patch with Magisk app." -ForegroundColor Gray
Write-Host "   - Pull magisk_patched.img back to PC, rename/tar it to AP_magisk.tar." -ForegroundColor Gray
Write-Host "3. Flash via Odin:" -ForegroundColor Yellow
Write-Host "   - Put phone in Download Mode again." -ForegroundColor Gray
Write-Host "   - Load AP_magisk.tar in [AP], BL, CP, CSC (HOME_CSC to keep data) in Odin." -ForegroundColor Gray
Write-Host "   - Click Start and enjoy permanent Magisk root!" -ForegroundColor Gray
Write-Host "==========================================================" -ForegroundColor Cyan
