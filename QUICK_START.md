# ⚡ Quick Start Guide

Get up and running with Hamza Ko Batayen in 10 minutes!

## 🚀 Fast Setup (For Developers)

### 1. Prerequisites Check
```bash
flutter doctor
```
Ensure all checks pass ✅

### 2. Clone & Install
```bash
git clone <repo-url>
cd hamza_ko_batayen
flutter pub get
```

### 3. Firebase Setup
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

Select your Firebase project and platforms (Android/iOS).

### 4. Firebase Console Setup

**Enable Services:**
1. Authentication → Email/Password ✅
2. Authentication → Google Sign-In ✅
3. Firestore Database → Create ✅
4. Storage → Enable ✅
5. Cloud Messaging → Enable ✅

**Add Security Rules:**
- Copy `firestore.rules` → Firestore Rules
- Copy `storage.rules` → Storage Rules
- Publish both

**Initialize Data:**

Create in Firestore:
```
config/locations
{
  "list": ["Lab 1", "Lab 2", "Office"]
}

config/categories
{
  "list": ["Electrical", "Hardware", "Network"]
}
```

### 5. Run the App
```bash
flutter run
```

### 6. Create Admin User

1. Register in the app
2. Go to Firestore → `users` → your user
3. Change `role: "reporter"` to `role: "admin"`
4. Restart app

## ✅ You're Done!

Test the app:
- ✅ Create a ticket as reporter
- ✅ View ticket as admin
- ✅ Update ticket status
- ✅ Export CSV report

## 🐛 Quick Troubleshooting

**Issue**: Firebase not configured
```bash
flutterfire configure
```

**Issue**: Google Sign-In fails
```bash
cd android
./gradlew signingReport
# Add SHA-1 to Firebase Console
```

**Issue**: Build fails
```bash
flutter clean
flutter pub get
flutter run
```

## 📱 Build Release

**Android APK:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## 🎉 Next Steps

- Read [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed setup
- Check [FEATURES.md](FEATURES.md) for all features
- See [README.md](README.md) for complete documentation

**Happy Coding! 🚀**
