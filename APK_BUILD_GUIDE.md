# 🚀 DealTrack - APK Build & Installation Guide

## Building APK for Android Phone Installation

Your **DealTrack ERP** app can be built as an APK file and installed directly on Android phones. This guide shows you how.

---

## 📋 Quick APK Build Command

### One-Line Build Command

```powershell
cd C:\Users\vivek\StudioProjects\dealtrackuser
flutter build apk --release
```

**Or for the D:\ version:**
```powershell
cd D:\dealtrackuser
flutter build apk --release
```

---

## ⏱️ Build Timeline

| Step | Duration | What Happens |
|------|----------|--------------|
| **Preparation** | 1 min | Flutter checks environment |
| **Compilation** | 5-10 min | Compiles Dart code to native code |
| **Gradle Build** | 10-20 min | Builds Android app |
| **Signing** | 2-3 min | Signs APK with debug key |
| **Packaging** | 1-2 min | Creates final APK file |
| **TOTAL** | **~20-40 min** | 🎉 APK Ready! |

---

## 📍 Where APK Will Be Located

After successful build:

```
C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\app-release.apk
```

**Or for D:\ version:**
```
D:\dealtrackuser\build\app\outputs\apk\release\app-release.apk
```

**File size:** Typically 50-100 MB

---

## 🔧 Step-by-Step APK Build Process

### Step 1: Clean Project (Optional but Recommended)

```powershell
cd C:\Users\vivek\StudioProjects\dealtrackuser
flutter clean
```

**Purpose:** Removes old build artifacts for a fresh build

---

### Step 2: Get Dependencies

```powershell
flutter pub get
```

**Purpose:** Ensures all packages are downloaded

---

### Step 3: Build Release APK

```powershell
flutter build apk --release
```

**What it does:**
- ✅ Compiles Dart code
- ✅ Builds native Android code
- ✅ Optimizes for release (smaller size)
- ✅ Signs with debug key
- ✅ Creates APK file

**Expected time:** 20-40 minutes (first build takes longer)

---

### Step 4: Verify APK Created

```powershell
# Check if APK exists
Get-Item C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\app-release.apk

# Or list all APK files
Get-ChildItem C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\
```

---

## 📱 Installing APK on Phone

### Method 1: Direct File Transfer (Easiest)

1. **Connect Phone to PC**
   - USB cable to your computer
   - Enable USB debugging on phone
   - Allow file transfer

2. **Copy APK to Phone**
   ```
   Source: C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\app-release.apk
   Destination: Phone Storage or Download folder
   ```

3. **Install on Phone**
   - Open Files app on phone
   - Navigate to the APK file
   - Tap it
   - Tap "Install"
   - Allow installation from unknown sources (if prompted)
   - Wait for installation
   - ✅ App installed!

### Method 2: Android Studio Device Manager

1. **Connect phone via USB**
2. **Enable USB debugging** on phone
3. **In Command Prompt:**
   ```powershell
   cd C:\Users\vivek\StudioProjects\dealtrackuser
   flutter install
   ```

### Method 3: Email or Cloud Transfer

1. Copy APK to cloud storage (Google Drive, OneDrive, etc.)
2. Download on phone
3. Tap APK to install

---

## ✅ System Requirements (Phone)

**Minimum:**
- ✅ Android 5.0+ (API Level 21+)
- ✅ 100 MB free storage
- ✅ Internet connection (for app features)

**Recommended:**
- ✅ Android 8.0+ (API Level 26+)
- ✅ 500 MB free storage
- ✅ WiFi for initial data sync

---

## 🔍 Build Verification

### After Build Completes, Check:

```powershell
# Check file exists
Test-Path "C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\app-release.apk"
# Expected: True

# Check file size
(Get-Item "C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\app-release.apk").Length / 1MB
# Expected: 50-100 MB

# Check file details
Get-Item "C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\app-release.apk" | Format-List FullName, Length, LastWriteTime
```

---

## 🚨 Troubleshooting Build Issues

### Issue: "Build Failed"

**Check:**
```powershell
# Verify Flutter is installed
flutter --version

# Check Android SDK
flutter doctor

# Clean and retry
flutter clean
flutter pub get
flutter build apk --release
```

### Issue: "Gradle Build Failed"

**Solutions:**
1. **Clear Gradle cache:**
   ```powershell
   cd C:\Users\vivek\StudioProjects\dealtrackuser\android
   ./gradlew clean
   cd ..
   ```

2. **Increase memory:**
   Edit: `android/gradle.properties`
   ```
   org.gradle.jvmargs=-Xmx4096m
   ```

3. **Update dependencies:**
   ```powershell
   flutter pub upgrade
   ```

### Issue: "Java/Kotlin Error"

**Solution:**
- Ensure JDK 11+ is installed
- Check: `java -version`
- Update `build.gradle.kts` if needed

### Issue: "Firebase Issues"

**Solution:**
```powershell
# Regenerate Firebase config
flutterfire configure
```

---

## 📦 Build Variants

### Debug APK (Larger, Slower)
```powershell
flutter build apk --debug
# Located: build/app/outputs/apk/debug/app-debug.apk
# Size: 150-200 MB
# Speed: Slower
# Use: Testing only
```

### Release APK (Smaller, Faster) ⭐ Recommended
```powershell
flutter build apk --release
# Located: build/app/outputs/apk/release/app-release.apk
# Size: 50-100 MB
# Speed: Optimized
# Use: Installation on phone
```

### Split APKs (For Large Apps)
```powershell
flutter build apk --split-per-abi --release
# Creates: app-armeabi-v7a-release.apk
#          app-arm64-v8a-release.apk
#          app-x86-release.apk
# Smaller files, one per architecture
```

---

## 📊 Your App Specifications

| Property | Value |
|----------|-------|
| App Name | DealTrack |
| Package | com.example.dealtrackuser |
| Version | 1.0.0 |
| Build Number | 1 |
| Min Android | API 21 (Android 5.0) |
| Target Android | API 34 (Android 14) |
| Compile Android | API 34 |

---

## 🔐 Security Notes

### Current Setup (Debug Signing)

Your APK is signed with a **debug key** (temporary, for testing only):
- ✅ Good for: Personal testing
- ✅ Good for: Team testing
- ❌ Not for: Google Play Store
- ❌ Not for: Production distribution

### For Production Release (Optional Future)

You would need to:
1. Create a signing key
2. Configure release signing in `build.gradle.kts`
3. Sign APK with production key
4. Upload to Google Play Store

---

## 📝 App Startup on Phone

When you launch the app on phone:

1. **Login Screen** appears (first time)
2. **Firebase** connects (requires internet)
3. **Enter Credentials** (admin email + password)
4. **Dashboard** loads based on user role:
   - Admin Dashboard (if admin account)
   - Sales Dashboard (if sales manager)
   - Client Dashboard (if client)
   - Planning Manager Dashboard (if planning manager)
   - Vendor Dashboard (if vendor)

---

## 🎯 Common Next Steps

### After Installation

1. **Test on Device**
   - Tap app to launch
   - Test login functionality
   - Verify Firebase connection
   - Test key features

2. **Debug Issues**
   - Check internet connection
   - Verify Firebase credentials
   - Check app permissions
   - View logs: `flutter logs`

3. **Distribute**
   - Share APK with team
   - Upload to Google Play (optional)
   - Create GitHub releases

---

## 📱 Phone Permissions (Auto-Requested)

The app will request:

✅ **Camera** - For image picker (product/client photos)  
✅ **Files** - For file picker (document uploads)  
✅ **Photos** - For image selection  
✅ **Internet** - For Firebase sync  
✅ **Storage** - For PDF generation  

Grant when prompted!

---

## 🚀 Full Build Command Summary

```powershell
# Navigate to project
cd C:\Users\vivek\StudioProjects\dealtrackuser

# Clean (optional)
flutter clean

# Get dependencies
flutter pub get

# Build Release APK
flutter build apk --release

# Verify
Get-Item build/app/outputs/apk/release/app-release.apk

# Copy to phone or share
# Done! 🎉
```

---

## 📊 Expected Output

When build completes successfully:

```
Realease/Release (APK) success!
Size: 65.3 MB
Location: C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\app-release.apk
Status: ✅ Ready to install
```

---

## 🎓 Additional Resources

- **Flutter Build Docs:** https://flutter.dev/docs/deployment/android
- **Android Studio:** For testing
- **Firebase Console:** Monitor app data
- **Google Play Console:** For distribution (optional)

---

## ✅ Final Checklist

Before distributing APK:

- [ ] APK built successfully
- [ ] File size is reasonable (50-100 MB)
- [ ] File path verified
- [ ] Phone has USB debugging enabled
- [ ] Internet connection tested
- [ ] Firebase project ID confirmed
- [ ] App launches on test device
- [ ] Login works
- [ ] Key features tested

---

**Build Status:** Ready to execute  
**Project:** DealTrack ERP  
**Version:** 1.0.0  
**Android:** API 21-34  
**Date:** March 1, 2026  

## 🚀 Ready to build? Run this command:

```powershell
cd C:\Users\vivek\StudioProjects\dealtrackuser; flutter build apk --release
```

**Expected duration:** 20-40 minutes  
**Result:** APK ready for phone installation! ✅

