# 🔧 Troubleshooting Guide

Common issues and their solutions for Hamza Ko Batayen app.

---

## 🚨 Flutter Issues

### Issue: "Flutter command not found"

**Cause:** Flutter not installed or not in PATH

**Solution:**
1. Download Flutter SDK: https://flutter.dev/docs/get-started/install/windows
2. Extract to `C:\flutter`
3. Add to PATH:
   - Search "Environment Variables" in Windows
   - Edit "Path" variable
   - Add: `C:\flutter\bin`
4. Restart Command Prompt
5. Verify: `flutter --version`

---

### Issue: "Flutter doctor shows errors"

**Solution:**
```bash
flutter doctor -v
```

Common fixes:
- **Android toolchain:** Install Android Studio
- **Chrome:** Install Google Chrome browser
- **Visual Studio:** Install Visual Studio 2022 (for Windows desktop)

---

### Issue: "Dependencies error / Package not found"

**Solution:**
```bash
flutter clean
flutter pub get
```

If still fails:
```bash
flutter pub cache repair
flutter pub get
```

---

## 🔥 Firebase Issues

### Issue: "Firebase not configured"

**Cause:** firebase_options.dart not generated

**Solution:**
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

Select your Firebase project when prompted.

---

### Issue: "Google Sign-In not working"

**Cause:** SHA-1 fingerprint not added to Firebase

**Solution:**
1. Get SHA-1 fingerprint:
```bash
cd android
gradlew signingReport
```

2. Copy SHA-1 fingerprint
3. Go to Firebase Console → Project Settings → Your Android App
4. Add SHA-1 fingerprint
5. Download new `google-services.json`
6. Replace in `android/app/google-services.json`
7. Rebuild app

---

### Issue: "Firestore permission denied"

**Cause:** Security rules not published or incorrect

**Solution:**
1. Go to Firebase Console → Firestore → Rules
2. Copy content from `firestore.rules` file
3. Click "Publish"
4. Wait 1-2 minutes for rules to propagate
5. Try again

**Quick test rule (for debugging only):**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

---

### Issue: "Storage upload fails"

**Cause:** Storage rules not published

**Solution:**
1. Go to Firebase Console → Storage → Rules
2. Copy content from `storage.rules` file
3. Click "Publish"

---

## 📱 Build Issues

### Issue: "Build fails with Gradle error"

**Solution:**
```bash
cd android
gradlew clean
cd ..
flutter clean
flutter pub get
flutter build apk
```

---

### Issue: "APK too large"

**Solution:**
Build app bundle instead:
```bash
flutter build appbundle --release
```

Or enable code shrinking in `android/app/build.gradle`:
```gradle
buildTypes {
    release {
        minifyEnabled true
        shrinkResources true
    }
}
```

---

### Issue: "App crashes on startup"

**Possible causes and solutions:**

1. **Firebase not configured:**
   - Run `flutterfire configure`

2. **google-services.json missing:**
   - Download from Firebase Console
   - Place in `android/app/`

3. **Dependencies mismatch:**
   ```bash
   flutter clean
   flutter pub get
   ```

4. **Check logs:**
   ```bash
   flutter logs
   ```

---

## 🌐 Web Issues

### Issue: "Web not enabled"

**Solution:**
```bash
flutter config --enable-web
flutter create .
flutter run -d chrome
```

---

### Issue: "Chrome not found"

**Solution:**
1. Install Google Chrome
2. Or use Edge:
```bash
flutter run -d edge
```

---

### Issue: "CORS error in web"

**Cause:** Firebase Storage CORS not configured

**Solution:**
1. Create `cors.json`:
```json
[
  {
    "origin": ["*"],
    "method": ["GET"],
    "maxAgeSeconds": 3600
  }
]
```

2. Apply CORS:
```bash
gsutil cors set cors.json gs://your-bucket-name
```

---

## 🖥️ Windows Desktop Issues

### Issue: "Windows desktop not enabled"

**Solution:**
```bash
flutter config --enable-windows-desktop
flutter create .
flutter run -d windows
```

---

### Issue: "Visual Studio required"

**Solution:**
1. Install Visual Studio 2022 Community Edition
2. Select "Desktop development with C++"
3. Restart
4. Run: `flutter doctor`

---

## 📸 Camera/Photo Issues

### Issue: "Camera not working in web"

**Expected:** Camera doesn't work perfectly in web browser

**Solution:** Use file picker instead (already implemented)

---

### Issue: "Photos not uploading"

**Checklist:**
- [ ] Storage rules published
- [ ] Internet connection active
- [ ] File size < 5MB
- [ ] User authenticated
- [ ] Storage enabled in Firebase Console

**Debug:**
```dart
// Check console for errors
print('Uploading photo...');
try {
  final url = await _storageService.uploadTicketPhoto(file, ticketId);
  print('Upload success: $url');
} catch (e) {
  print('Upload error: $e');
}
```

---

## 🔔 Notification Issues

### Issue: "Notifications not working"

**Checklist:**
- [ ] Test on physical device (not emulator)
- [ ] Notification permissions granted
- [ ] FCM token saved in Firestore
- [ ] Cloud Functions deployed
- [ ] Internet connection active

**Debug:**
```bash
# Check FCM token
flutter logs | grep "FCM"
```

---

### Issue: "Cloud Functions not deploying"

**Solution:**
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Deploy
firebase deploy --only functions
```

**Check logs:**
```bash
firebase functions:log
```

---

## 🔐 Authentication Issues

### Issue: "Email sign-in not working"

**Checklist:**
- [ ] Email/Password enabled in Firebase Console
- [ ] Valid email format
- [ ] Password at least 6 characters
- [ ] Internet connection active

---

### Issue: "User role not updating"

**Solution:**
1. Go to Firestore Console
2. Navigate to `users` collection
3. Find user document
4. Edit `role` field manually
5. Change to "admin" or "reporter"
6. Save
7. User must logout and login again

---

## 💾 Data Issues

### Issue: "Tickets not showing"

**Debug steps:**
1. Check Firestore Console - are tickets there?
2. Check security rules - can user read tickets?
3. Check user authentication - is user logged in?
4. Check console logs for errors

**Quick fix:**
```dart
// Add debug logging in dashboard_screen.dart
StreamBuilder<List<Ticket>>(
  stream: _firestoreService.streamAllTickets(),
  builder: (context, snapshot) {
    print('Connection state: ${snapshot.connectionState}');
    print('Has data: ${snapshot.hasData}');
    print('Has error: ${snapshot.hasError}');
    if (snapshot.hasError) print('Error: ${snapshot.error}');
    // ... rest of code
  },
)
```

---

### Issue: "Config data not loading"

**Solution:**
1. Go to Firestore Console
2. Create collection: `config`
3. Create document: `locations`
   ```json
   {
     "list": ["Lab 1", "Lab 2", "Office"]
   }
   ```
4. Create document: `categories`
   ```json
   {
     "list": ["Electrical", "Hardware", "Network"]
   }
   ```

---

## 🌐 Network Issues

### Issue: "No internet connection"

**Solution:**
- Check WiFi/mobile data
- Test: `ping google.com`
- Check firewall settings
- Try different network

---

### Issue: "Slow performance"

**Possible causes:**
1. **Large images:** Compress before upload
2. **Too many tickets:** Implement pagination
3. **Slow internet:** Use offline mode
4. **Debug mode:** Build release APK

---

## 🔍 Debugging Tips

### Enable Debug Logging

Add to `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Enable debug logging
  if (kDebugMode) {
    print('=== DEBUG MODE ===');
  }
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const HamzaKoBatayenApp());
}
```

---

### Check Flutter Logs

```bash
# Real-time logs
flutter logs

# Filter logs
flutter logs | grep "Error"

# Save logs to file
flutter logs > logs.txt
```

---

### Check Firebase Console

1. **Authentication:** Check registered users
2. **Firestore:** Check data structure
3. **Storage:** Check uploaded files
4. **Functions:** Check execution logs
5. **Analytics:** Check app usage

---

## 🆘 Still Having Issues?

### 1. Clean Everything
```bash
flutter clean
cd android
gradlew clean
cd ..
flutter pub get
```

### 2. Update Flutter
```bash
flutter upgrade
flutter doctor
```

### 3. Check Documentation
- `README.md` - Main documentation
- `SETUP_GUIDE.md` - Setup instructions
- `FEATURES.md` - Feature details

### 4. Check Firebase Status
https://status.firebase.google.com

### 5. Create Issue
If problem persists, create an issue with:
- Error message
- Steps to reproduce
- Flutter version (`flutter --version`)
- Platform (Web/Android/Windows)
- Screenshots

---

## 📞 Quick Help Commands

```bash
# Check Flutter installation
flutter doctor -v

# Check available devices
flutter devices

# Clean and rebuild
flutter clean && flutter pub get

# Run with verbose logging
flutter run -v

# Check dependencies
flutter pub outdated

# Repair pub cache
flutter pub cache repair
```

---

**💡 Tip:** Most issues are solved by running `flutter clean` and `flutter pub get`!
