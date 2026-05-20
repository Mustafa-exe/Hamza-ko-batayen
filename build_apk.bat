@echo off
echo ========================================
echo  Hamza Ko Batayen - Build APK
echo ========================================
echo.

echo [1/3] Cleaning previous builds...
call flutter clean

echo.
echo [2/3] Getting dependencies...
call flutter pub get

echo.
echo [3/3] Building debug APK...
call flutter build apk --debug

echo.
echo ========================================
echo  BUILD COMPLETE!
echo ========================================
echo.
echo APK Location:
echo build\app\outputs\flutter-apk\app-debug.apk
echo.
echo Next Steps:
echo 1. Upload APK to Google Drive
echo 2. Download on your phone
echo 3. Install and test!
echo.
echo Opening APK folder...
start "" "build\app\outputs\flutter-apk"

pause
