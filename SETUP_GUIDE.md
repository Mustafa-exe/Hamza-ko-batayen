# 🚀 Complete Setup Guide for Hamza Ko Batayen

This guide will walk you through setting up the complete Flutter app with Firebase backend.

## 📋 Prerequisites

Before you begin, ensure you have:

1. **Flutter SDK** (3.0 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Verify installation: `flutter doctor`

2. **Firebase Account**
   - Create account at: https://console.firebase.google.com

3. **Code Editor**
   - VS Code with Flutter extension, OR
   - Android Studio with Flutter plugin

4. **Node.js** (for Cloud Functions - optional)
   - Download from: https://nodejs.org

---

## 🔥 Step 1: Firebase Project Setup

### 1.1 Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Add project"
3. Enter project name: `hamza-ko-batayen`
4. Disable Google Analytics (optional)
5. Click "Create project"

### 1.2 Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get started"
3. Enable **Email/Password** sign-in method
4. Enable **Google** sign-in method
   - Add your support email
   - Click "Save"

### 1.3 Create Firestore Database

1. Go to **Firestore Database**
2. Click "Create database"
3. Select **Start in production mode**
4. Choose a location (closest to your users)
5. Click "Enable"

### 1.4 Setup Firebase Storage

1. Go to **Storage**
2. Click "Get started"
3. Start in **production mode**
4. Use same location as Firestore
5. Click "Done"

### 1.5 Enable Cloud Messaging

1. Go to **Cloud Messaging**
2. Note down your **Server Key** (for later use)

---

## 📱 Step 2: Flutter Project Setup

### 2.1 Install Dependencies

```bash
cd hamza_ko_batayen
flutter pub get
```

### 2.2 Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

Add to PATH if needed (Windows):
```bash
set PATH=%PATH%;%LOCALAPPDATA%\Pub\Cache\bin
```

### 2.3 Configure Firebase

```bash
flutterfire configure
```

This will:
- Prompt you to select your Firebase project
- Generate `firebase_options.dart` with your configuration
- Configure Android and iOS apps automatically

Select:
- Your Firebase project: `hamza-ko-batayen`
- Platforms: Android, iOS (select both)

---

## 🔐 Step 3: Security Rules Setup

### 3.1 Firestore Rules

1. Go to **Firestore Database** → **Rules**
2. Copy content from `firestore.rules` file
3. Paste and click **Publish**

### 3.2 Storage Rules

1. Go to **Storage** → **Rules**
2. Copy content from `storage.rules` file
3. Paste and click **Publish**

---

## 📊 Step 4: Initialize Firestore Data

### 4.1 Create Config Collection

In Firestore Console, create these documents:

**Collection: `config`**

**Document 1: `locations`**
```json
{
  "list": [
    "Lab 1",
    "Lab 2",
    "Lab 3",
    "Class A",
    "Class B",
    "Class C",
    "Office",
    "Library",
    "Cafeteria"
  ]
}
```

**Document 2: `categories`**
```json
{
  "list": [
    "Electrical",
    "Hardware",
    "Network",
    "Furniture",
    "AC/Heating",
    "Plumbing",
    "Cleaning",
    "Security",
    "Other"
  ]
}
```

---

## 👤 Step 5: Create Admin User

### 5.1 Register First User

1. Run the app: `flutter run`
2. Click "Register"
3. Fill in details:
   - Name: Hamza (or your name)
   - Email: your-email@example.com
   - Password: (secure password)
4. Click "Register"

### 5.2 Make User Admin

1. Go to Firestore Console
2. Navigate to `users` collection
3. Find your user document (by email)
4. Edit the document
5. Change `role` field from `"reporter"` to `"admin"`
6. Save changes
7. Restart the app

---

## 🔔 Step 6: Push Notifications Setup (Optional)

### 6.1 Android Setup

1. In Firebase Console, go to **Project Settings**
2. Select **Android app**
3. Download `google-services.json`
4. Place it in: `android/app/google-services.json`

### 6.2 iOS Setup (if building for iOS)

1. In Firebase Console, go to **Project Settings**
2. Select **iOS app**
3. Download `GoogleService-Info.plist`
4. Add to Xcode project in `ios/Runner/`

### 6.3 Test Notifications

1. Run the app on a physical device
2. Grant notification permissions
3. Create a test ticket
4. Admin should receive notification

---

## ☁️ Step 7: Cloud Functions Setup (Optional)

Cloud Functions enable automatic notifications.

### 7.1 Install Firebase CLI

```bash
npm install -g firebase-tools
```

### 7.2 Login to Firebase

```bash
firebase login
```

### 7.3 Initialize Firebase

```bash
firebase init
```

Select:
- Functions
- Use existing project: `hamza-ko-batayen`
- Language: JavaScript
- ESLint: No
- Install dependencies: Yes

### 7.4 Deploy Functions

```bash
cd functions
npm install
cd ..
firebase deploy --only functions
```

---

## 🧪 Step 8: Testing

### 8.1 Test as Reporter

1. Create a new account (different email)
2. This user will be a "Reporter" by default
3. Create a ticket:
   - Select location
   - Select category
   - Add description
   - Set priority
   - Attach photos (optional)
   - Submit

### 8.2 Test as Admin

1. Login with admin account
2. View all tickets on dashboard
3. Click on a ticket
4. Update status to "In Progress"
5. Update status to "Resolved"
6. Add resolution notes
7. Check if reporter received notification

### 8.3 Test Reports

1. As admin, click Reports icon
2. View statistics and charts
3. Click "Export CSV"
4. Select filter (All/Open/Resolved)
5. Share the CSV file

---

## 🎨 Step 9: Customization (Optional)

### 9.1 Change App Name

Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<application android:label="Your App Name">
```

### 9.2 Change App Icon

1. Create app icon (1024x1024 px)
2. Use tool: https://appicon.co
3. Replace icons in:
   - `android/app/src/main/res/mipmap-*/ic_launcher.png`
   - `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

### 9.3 Change Colors

Edit `lib/utils/constants.dart`:
```dart
static const Color primary = Color(0xFF2196F3); // Change this
```

---

## 🐛 Troubleshooting

### Issue: "Flutter not found"
**Solution**: Add Flutter to PATH
```bash
# Windows
set PATH=%PATH%;C:\path\to\flutter\bin

# Mac/Linux
export PATH="$PATH:/path/to/flutter/bin"
```

### Issue: "Firebase not configured"
**Solution**: Run `flutterfire configure` again

### Issue: "Google Sign-In not working"
**Solution**: 
1. Get SHA-1 fingerprint: `cd android && ./gradlew signingReport`
2. Add SHA-1 to Firebase Console → Project Settings → Android app

### Issue: "Notifications not working"
**Solution**:
1. Test on physical device (not emulator)
2. Grant notification permissions
3. Check FCM token is saved in Firestore
4. Verify Cloud Functions are deployed

### Issue: "Photos not uploading"
**Solution**:
1. Check Storage rules are published
2. Grant camera/storage permissions
3. Check file size < 5MB

---

## 📱 Step 10: Build Release APK

### For Android

```bash
flutter build apk --release
```

APK location: `build/app/outputs/flutter-apk/app-release.apk`

### For iOS

```bash
flutter build ios --release
```

Then open Xcode and archive the app.

---

## 🎉 You're Done!

Your "Hamza Ko Batayen" app is now fully set up and ready to use!

### Next Steps:

1. **Add more users**: Share the app with your team
2. **Customize locations**: Add your actual lab/classroom names
3. **Monitor usage**: Check Firebase Analytics
4. **Backup data**: Export Firestore data regularly

### Support

If you encounter any issues:
1. Check the troubleshooting section above
2. Review Firebase Console logs
3. Check Flutter logs: `flutter logs`
4. Create an issue in the repository

---

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev)
- [Material Design Guidelines](https://material.io/design)

---

**Happy Coding! 🚀**
