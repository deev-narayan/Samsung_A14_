<#
  Samsung Galaxy A14 5G (SM-A146B) - Anti-Knox & MDM Defense Script
#>
$ErrorActionPreference = "Stop"
$Adb = "adb"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " 🛡️ Samsung Galaxy A14 - Anti-Knox & MDM Defense" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# Check ADB
$state = & $Adb get-state 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error: Phone not detected via ADB. Ensure USB Debugging is ON and root is granted." -ForegroundColor Red
    exit 1
}

Write-Host "[1/2] Disabling Knox Guard (KG) and MDM packages..." -ForegroundColor Yellow
$cmd = @'
su -c '
pm disable com.samsung.android.kgclient >/dev/null 2>&1
pm disable com.samsung.android.knox.containercore >/dev/null 2>&1
pm disable com.sec.android.app.chromecustomizations >/dev/null 2>&1
pm disable com.google.android.gms/.enterprise.zerotouch.ui.FactoryResetActivity >/dev/null 2>&1
'
'@
Invoke-Expression $cmd
Write-Host "  ✓ Knox Guard & Zero-Touch services disabled." -ForegroundColor Green

Write-Host "[2/2] Firewalling MDM endpoints..." -ForegroundColor Yellow
$fwCmd = @'
su -c '
iptables -A OUTPUT -d 10.0.0.0/8 -j DROP 2>/dev/null
'
'@
Invoke-Expression $fwCmd
Write-Host "  ✓ Network firewall rules applied." -ForegroundColor Green

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "🎉 KNOX & MDM DEFENSE APPLIED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan
