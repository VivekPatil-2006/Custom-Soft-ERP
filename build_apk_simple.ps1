# Simple APK Build Script for DealTrack
# Run this with: powershell -ExecutionPolicy Bypass -File build_apk_simple.ps1

Write-Host "╔════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   DealTrack APK Build (Simple)    ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$projectPath = "C:\Users\vivek\StudioProjects\dealtrackuser"
$apkPath = "$projectPath\build\app\outputs\apk\release\app-release.apk"

# Step 1: Navigate to project
Write-Host "Step 1: Navigating to project..." -ForegroundColor Yellow
Set-Location $projectPath

# Step 2: Clean
Write-Host "Step 2: Cleaning project..." -ForegroundColor Yellow
flutter clean 2>&1 | Out-Null
Write-Host "  ✓ Cleaned" -ForegroundColor Green

# Step 3: Get dependencies
Write-Host "Step 3: Getting dependencies..." -ForegroundColor Yellow
flutter pub get 2>&1 | Out-Null
Write-Host "  ✓ Dependencies ready" -ForegroundColor Green

# Step 4: Build with Gradle directly
Write-Host "Step 4: Building APK with Gradle..." -ForegroundColor Yellow
Write-Host "  This may take 20-40 minutes..." -ForegroundColor Cyan
Write-Host ""

Set-Location "$projectPath\android"
& ".\gradlew.bat" assembleRelease 2>&1

Set-Location $projectPath

# Step 5: Check result
Write-Host ""
Write-Host "Step 5: Checking for APK..." -ForegroundColor Yellow

if (Test-Path $apkPath) {
    $apkFile = Get-Item $apkPath
    $apkSize = [math]::Round($apkFile.Length / 1MB, 2)

    Write-Host ""
    Write-Host "╔════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║   ✓ APK BUILD SUCCESSFUL!        ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Host "APK Details:" -ForegroundColor Green
    Write-Host "  File: $($apkFile.Name)" -ForegroundColor White
    Write-Host "  Size: $apkSize MB" -ForegroundColor White
    Write-Host "  Location: $apkPath" -ForegroundColor White
    Write-Host "  Created: $($apkFile.LastWriteTime)" -ForegroundColor White
    Write-Host ""
    Write-Host "Next Steps:" -ForegroundColor Cyan
    Write-Host "  1. Copy APK to your phone (USB or Google Drive)" -ForegroundColor White
    Write-Host "  2. Tap APK on phone to install" -ForegroundColor White
    Write-Host "  3. Open DealTrack and login" -ForegroundColor White
    Write-Host "  4. Enjoy your app! 🎉" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "╔════════════════════════════════════╗" -ForegroundColor Red
    Write-Host "║   ✗ APK BUILD FAILED               ║" -ForegroundColor Red
    Write-Host "╚════════════════════════════════════╝" -ForegroundColor Red
    Write-Host ""
    Write-Host "APK not found at expected location:" -ForegroundColor Red
    Write-Host "  $apkPath" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please check the output above for error messages." -ForegroundColor Yellow
    Write-Host "Common fixes:" -ForegroundColor Cyan
    Write-Host "  1. Ensure you have 10+ GB free disk space" -ForegroundColor White
    Write-Host "  2. Check your internet connection" -ForegroundColor White
    Write-Host "  3. Run: flutter doctor" -ForegroundColor White
    Write-Host "  4. Contact support with error details" -ForegroundColor White
}

Write-Host ""
Read-Host "Press Enter to exit"

