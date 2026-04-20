# 📱 DealTrack APK Installation Guide for Android Phone

## Complete Guide to Installing DealTrack on Your Phone

---

## 🚀 Quick Start (3 Steps)

### 1. Build APK
```powershell
cd C:\Users\vivek\StudioProjects\dealtrackuser
flutter build apk --release
```

**Or use the helper script:**
- **Batch:** Double-click `build_apk.bat`
- **PowerShell:** Run `.\build_apk.ps1`

**Time:** 20-40 minutes

---

### 2. Copy APK to Phone
```
Source: C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\app-release.apk
Destination: Phone storage
```

---

### 3. Install on Phone
1. Open Files app on phone
2. Find the APK
3. Tap it
4. Tap "Install"
5. Done! ✅

---

## 📋 Prerequisites

### On Computer
✅ Flutter installed  
✅ Android SDK installed  
✅ 30-40 minutes time  
✅ ~3 GB free disk space (for build)  

### On Phone
✅ Android 5.0+ (API 21+) - Check: Settings → About → Android version  
✅ 100 MB free storage  
✅ Internet connection (WiFi recommended)  
✅ USB debugging enabled (see below)  

---

## 🔧 Enable USB Debugging on Phone

**For Android 11 and earlier:**
1. Settings → About phone
2. Tap "Build number" 7 times
3. Go back to Settings
4. Developer options → USB debugging → Enable

**For Android 12+:**
1. Settings → About phone
2. Tap "Build number" 7 times
3. Settings → System → Developer options → USB debugging → Enable

---

## 📂 APK Locations

### Release APK (Use This)
```
C:\Users\vivek\StudioProjects\dealtrackuser\
  └── build/
      └── app/
          └── outputs/
              └── apk/
                  └── release/
                      └── app-release.apk ✅
```

### Debug APK (Not recommended for phones)
```
C:\Users\vivek\StudioProjects\dealtrackuser\
  └── build/
      └── app/
          └── outputs/
              └── apk/
                  └── debug/
                      └── app-debug.apk ❌
```

---

## 📱 Installation Methods

### Method 1: File Transfer (Easiest) ⭐

**Step 1: Connect Phone**
```
1. Connect phone to PC via USB cable
2. Choose "File Transfer" or "MTP" mode
3. Allow file access on phone
```

**Step 2: Copy APK**
```
1. Open File Explorer on PC
2. Navigate: C:\Users\vivek\StudioProjects\dealtrackuser\build\app\outputs\apk\release\
3. Copy: app-release.apk
4. Paste to: Phone → Downloads or Internal Storage
```

**Step 3: Install on Phone**
```
1. Open Files app on phone
2. Navigate to where you pasted APK
3. Tap app-release.apk
4. Tap "Install"
5. If prompted: "Allow installation from unknown sources" → Allow
6. Wait for installation
7. Tap "Open"
```

---

### Method 2: Flutter Install (Automatic)

**Requirements:**
- Phone connected via USB
- USB debugging enabled
- Flutter in PATH

**Command:**
```powershell
cd C:\Users\vivek\StudioProjects\dealtrackuser
flutter install
```

**What it does:**
- Builds APK
- Installs on connected phone
- Launches app
- Shows logs

---

### Method 3: Cloud/Email Transfer

**Step 1: Upload APK**
```
1. Upload APK to Google Drive, OneDrive, or email it to yourself
```

**Step 2: Download on Phone**
```
1. Open browser on phone
2. Download from Google Drive / OneDrive / email
3. Tap APK to install
```

---

### Method 4: Android Studio Device Manager

**If you have Android Studio:**
```
1. Open Android Studio
2. Connect phone via USB
3. Tools → AVD Manager
4. Your device should appear
5. Click "..." → "Device File Explorer"
6. Right-click → "Upload Files"
7. Upload APK
8. On phone: Open Files, find APK, tap to install
```

---

## ✅ Verification Steps

### After Installation, Check:

**On Phone:**
1. ✅ App appears in app drawer
2. ✅ App launches when tapped
3. ✅ Login screen appears
4. ✅ Can enter email
5. ✅ Can enter password
6. ✅ Firebase connects (may take 5-10 seconds)

**Common Permissions:**
```
Allow camera access? → Allow
Allow file access? → Allow
Allow location? → Allow
```

---

## 🔐 First Launch on Phone

### What Happens:
1. **Splash screen** appears (loading)
2. **Login screen** appears
3. **Enter email** (your admin account or test account)
4. **Enter password**
5. **Firebase verification** (5-10 seconds)
6. **Dashboard loads** (based on your role)

### Admin Dashboard:
- Overview cards (sales, clients, quotations)
- Charts and analytics
- Quick actions (manage clients, create sales manager, etc.)

### Sales Manager Dashboard:
- Enquiries list
- Quotations
- Invoices
- Clients

### Client Dashboard:
- View quotations
- Track payments
- View invoices
- See order status

---

## 🚨 Troubleshooting Installation

### Issue: "App Not Installed"
**Solutions:**
```
1. Check: Android version (must be 5.0+)
2. Check: 100 MB free storage
3. Check: Downloaded complete APK (try re-downloading)
4. Try: Uninstall any previous version first
5. Try: Allow installation from unknown sources in Settings
```

### Issue: "Installation Blocked by Play Protect"
**Solution:**
```
1. Tap "More details"
2. Tap "Install anyway"
3. Or disable Play Protect temporarily (Settings → Google Play)
```

### Issue: "Insufficient Storage"
**Solution:**
```
1. Delete unnecessary files
2. Clear cache (Settings → Apps → DealTrack → Storage → Clear Cache)
3. Need at least 100 MB free
```

### Issue: "Cannot Connect to Firebase"
**Solutions:**
```
1. Check internet connection (Settings → WiFi)
2. Check if Firebase project is accessible
3. Check Firebase console for errors
4. Try: Clear app cache and retry
```

### Issue: "Login Failed"
**Solutions:**
```
1. Verify email address (case-sensitive)
2. Verify password
3. Check internet connection
4. Check if user exists in Firebase Auth
5. Try: Reset password on web console
```

---

## 🎯 App Features to Test

After installation, test these features:

### Basic:
- [ ] Login works
- [ ] Dashboard loads
- [ ] Navigation works (tap bottom tabs)
- [ ] Can view lists (clients, enquiries, etc.)

### For Admin:
- [ ] Can view all dashboards
- [ ] Can create clients
- [ ] Can create products
- [ ] Can create sales managers
- [ ] Charts display correctly

### For Sales Manager:
- [ ] Can view clients
- [ ] Can create enquiries
- [ ] Can create quotations
- [ ] Can create invoices

### For Client:
- [ ] Can view quotations
- [ ] Can view invoices
- [ ] Can make payments
- [ ] Can track orders

---

## 📊 APK Specifications

| Property | Value |
|----------|-------|
| **App Name** | DealTrack |
| **Package Name** | com.example.dealtrackuser |
| **Version** | 1.0.0 |
| **Build Number** | 1 |
| **Min Android** | API 21 (Android 5.0) |
| **Target Android** | API 34 (Android 14) |
| **Size** | 50-100 MB |
| **Architecture** | ARM (armeabi-v7a), ARM64 (arm64-v8a), x86 |

---

## 🔄 Updating APK

### To Update:
```
1. Build new APK: flutter build apk --release
2. Copy to phone
3. Tap APK (will offer to update)
4. Tap "Update"
5. Done!
```

### Or:
```
1. Uninstall old version
2. Install new APK
```

---

## 📱 Phone Permissions Explained

When you first launch the app, it may ask for:

| Permission | Why Needed |
|-----------|-----------|
| **Camera** | Upload product photos, client photos |
| **Files** | Upload documents, select files |
| **Photos** | Choose images from gallery |
| **Internet** | Connect to Firebase backend |
| **Storage** | Generate PDF files, save downloads |

**Grant all permissions for full functionality!**

---

## 🆘 Need Help?

### Check These Resources:
1. **APK_BUILD_GUIDE.md** - Build issues
2. **SETUP_INDEPENDENT_PROJECT.md** - Environment issues
3. **Flutter docs:** https://flutter.dev/docs/deployment/android
4. **Firebase docs:** https://firebase.google.com/docs

### Common Commands:
```powershell
# Check device
adb devices

# Install APK
adb install C:\path\to\app-release.apk

# View logs
flutter logs

# Check Flutter doctor
flutter doctor

# Uninstall app
adb uninstall com.example.dealtrackuser
```

---

## ✨ Best Practices

✅ **Do:**
- Use Release APK (faster, smaller)
- Test on actual device (not emulator)
- Enable USB debugging before connecting
- Keep APK file for future installations
- Grant all permissions
- Test with WiFi before cellular data

❌ **Don't:**
- Use Debug APK on phones
- Share APK from other sources
- Modify APK after download
- Install on phones without 100 MB free
- Use outdated Android versions

---

## 📋 Installation Checklist

Before installing:
- [ ] APK file exists and is 50-100 MB
- [ ] Phone has Android 5.0+
- [ ] Phone has 100 MB free storage
- [ ] Internet connection available
- [ ] USB debugging enabled (if using USB method)
- [ ] Firebase project is accessible

During installation:
- [ ] File transfer completes
- [ ] APK installation prompts appear
- [ ] Installation completes
- [ ] App appears in app drawer

After installation:
- [ ] App launches successfully
- [ ] Login screen appears
- [ ] Credentials work
- [ ] Dashboard loads
- [ ] Firebase connected

---

## 🎉 Success!

When you see your DealTrack app running on your phone:

✅ **You successfully built and installed an Android app!**

Now you can:
- Test all features
- Share with team members
- Get feedback
- Plan improvements
- Prepare for Google Play release (optional)

---

## 📞 Next Steps

1. **Test the app thoroughly**
2. **Collect feedback**
3. **Note any bugs**
4. **Plan improvements**
5. **Build updated version**
6. **Share with more users**
7. **Consider Google Play release** (optional)

---

**Build Date:** March 1, 2026  
**Project:** DealTrack ERP  
**Version:** 1.0.0  
**Status:** Ready for Installation  

**Congratulations! 🎉 Your APK is ready to install on your phone!**

