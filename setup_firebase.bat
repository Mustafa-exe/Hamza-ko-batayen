@echo off
echo ========================================
echo  Hamza Ko Batayen - Firebase Setup
echo ========================================
echo.

echo This script will help you configure Firebase
echo.
echo Prerequisites:
echo - Firebase account created
echo - Firebase project created
echo.

pause

echo.
echo [1/2] Installing FlutterFire CLI...
call dart pub global activate flutterfire_cli

echo.
echo [2/2] Configuring Firebase...
echo.
echo Please select your Firebase project when prompted
echo.

call flutterfire configure

echo.
echo ========================================
echo  FIREBASE SETUP COMPLETE!
echo ========================================
echo.
echo Next Steps:
echo 1. Go to Firebase Console
echo 2. Enable Authentication (Email/Password + Google)
echo 3. Create Firestore Database
echo 4. Enable Firebase Storage
echo 5. Add security rules from firestore.rules
echo 6. Initialize data (config/locations and config/categories)
echo.
echo See SETUP_GUIDE.md for detailed instructions
echo.

pause
