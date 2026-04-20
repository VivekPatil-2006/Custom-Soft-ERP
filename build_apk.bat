@echo off
REM DealTrack APK Build Script
REM Automates the APK build process

echo.
echo ============================================
echo    DealTrack APK Build Script
echo ============================================
echo.

REM Check if running from correct location
if not exist "pubspec.yaml" (
    echo ERROR: This script must be run from project root
    echo Current directory: %CD%
    echo Expected: C:\Users\vivek\StudioProjects\dealtrackuser
    pause
    exit /b 1
)

echo Step 1: Cleaning project...
call flutter clean
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to clean project
    pause
    exit /b 1
)
echo ✓ Project cleaned

echo.
echo Step 2: Getting dependencies...
call flutter pub get
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to get dependencies
    pause
    exit /b 1
)
echo ✓ Dependencies obtained

echo.
echo Step 3: Building Release APK...
echo This may take 20-40 minutes on first build...
echo.
call flutter build apk --release
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: APK build failed
    pause
    exit /b 1
)
echo ✓ Build completed

echo.
echo Step 4: Verifying APK...
if exist "build\app\outputs\apk\release\app-release.apk" (
    echo ✓ APK file found!
    echo.
    dir /s "build\app\outputs\apk\release\app-release.apk"
    echo.
    echo ============================================
    echo ✓ APK BUILD SUCCESS!
    echo ============================================
    echo.
    echo APK Location: build\app\outputs\apk\release\app-release.apk
    echo.
    echo Next steps:
    echo 1. Connect phone via USB
    echo 2. Copy APK to phone
    echo 3. Tap APK on phone to install
    echo 4. Grant permissions when prompted
    echo 5. Open app and login
    echo.
) else (
    echo ERROR: APK file not found after build
    echo Please check the build output above for errors
)

pause

