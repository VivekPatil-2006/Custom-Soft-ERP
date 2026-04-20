@echo off
REM Direct APK Build with Gradle
REM This script builds the APK directly using Gradle instead of Flutter CLI

echo.
echo ============================================
echo    Direct APK Build (Gradle-based)
echo ============================================
echo.

cd /d C:\Users\vivek\StudioProjects\dealtrackuser

echo Step 1: Cleaning...
call flutter clean
if errorlevel 1 goto error

echo.
echo Step 2: Getting dependencies...
call flutter pub get
if errorlevel 1 goto error

echo.
echo Step 3: Building APK with direct Gradle call...
cd android

echo Running: gradlew assembleRelease
call gradlew.bat assembleRelease
if errorlevel 1 (
    cd ..
    goto error
)

cd ..

echo.
echo Step 4: Checking for APK...
if exist "build\app\outputs\apk\release\app-release.apk" (
    echo.
    echo ============================================
    echo SUCCESS! APK BUILD COMPLETE!
    echo ============================================
    echo.
    dir /s "build\app\outputs\apk\release\app-release.apk"
    echo.
    echo APK is ready at:
    echo build\app\outputs\apk\release\app-release.apk
    echo.
    goto end
) else (
    echo.
    echo APK not found in expected location
    echo Check the output above for errors
    goto error
)

:error
echo.
echo ERROR: Build failed!
echo Please check the output above for details
pause
exit /b 1

:end
echo.
echo Build completed successfully!
pause
exit /b 0

