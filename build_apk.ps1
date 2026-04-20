# PowerShell Script to Build DealTrack APK
# Run: .\build_apk.ps1

# Color output
function Write-Success { Write-Host $args -ForegroundColor Green }
function Write-Error-Custom { Write-Host $args -ForegroundColor Red }
function Write-Info { Write-Host $args -ForegroundColor Cyan }

Write-Host "`n" + "=" * 50
Write-Info "       DealTrack APK Build Script"
Write-Host "=" * 50 + "`n"

# Verify we're in the right directory
if (!(Test-Path "pubspec.yaml")) {
    Write-Error-Custom "ERROR: pubspec.yaml not found"
    Write-Host "This script must be run from: C:\Users\vivek\StudioProjects\dealtrackuser"
    Write-Host "Current location: $(Get-Location)"
    exit 1
}

# Step 1: Clean
Write-Info "Step 1: Cleaning project..."
try {
    flutter clean 2>&1 | Out-Null
    Write-Success "✓ Project cleaned"
} catch {
    Write-Error-Custom "✗ Failed to clean project: $_"
    exit 1
}

# Step 2: Get dependencies
Write-Info "`nStep 2: Getting dependencies..."
try {
    flutter pub get 2>&1 | Out-Null
    Write-Success "✓ Dependencies obtained"
} catch {
    Write-Error-Custom "✗ Failed to get dependencies: $_"
    exit 1
}

# Step 3: Build APK
Write-Info "`nStep 3: Building optimized split APKs..."
Write-Host "This may take 20-40 minutes on first build...`n"
try {
    flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols
    if ($LASTEXITCODE -ne 0) {
        Write-Error-Custom "✗ APK build failed"
        exit 1
    }
    Write-Success "✓ Build completed"
} catch {
    Write-Error-Custom "✗ Build error: $_"
    exit 1
}

# Step 4: Verify APKs
Write-Info "`nStep 4: Verifying split APKs..."
$apkDir = "build\app\outputs\flutter-apk"
$apkItems = @()
if (Test-Path $apkDir) {
    $apkItems = Get-ChildItem $apkDir -Filter "app-*-release.apk" | Sort-Object Name
}

if ($apkItems.Count -gt 0) {

    Write-Host "`n" + "=" * 50
    Write-Success "✓ APK BUILD SUCCESS!"
    Write-Host "=" * 50 + "`n"

    Write-Host "APK Details:"
    foreach ($apkItem in $apkItems) {
        $apkSize = [math]::Round($apkItem.Length / 1MB, 2)
        Write-Host "  Name: $($apkItem.Name)"
        Write-Host "  Size: $apkSize MB"
        Write-Host "  Location: $($apkItem.FullName)"
        Write-Host "  Created: $($apkItem.LastWriteTime)"
        Write-Host ""
    }

    Write-Host "Recommended for most modern phones: app-arm64-v8a-release.apk"

    Write-Host "`nNext Steps:"
    Write-Host "  1. Connect phone via USB cable"
    Write-Host "  2. Copy APK to phone (or use: flutter install)"
    Write-Host "  3. Tap APK on phone to install"
    Write-Host "  4. Grant permissions when prompted"
    Write-Host "  5. Open app and login"
    Write-Host "`nNotes:"
    Write-Host "  • Requires Android 5.0+ (API 21)"
    Write-Host "  • Needs ~100 MB free storage on phone"
    Write-Host "  • Requires internet connection for Firebase"

} else {
    Write-Error-Custom "`n✗ Split APK files not found!"
    Write-Host "Build may have failed. Check output above for errors.`n"
    exit 1
}

Write-Host "`n"
Read-Host "Press Enter to exit"

