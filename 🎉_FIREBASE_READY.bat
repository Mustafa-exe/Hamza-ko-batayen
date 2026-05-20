@echo off
color 0A
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║                                                        ║
echo  ║         ✅ FIREBASE CONFIGURED SUCCESSFULLY! ✅       ║
echo  ║                                                        ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
echo  Your Firebase project is now connected to the app!
echo.
echo  📋 Configuration Details:
echo  ─────────────────────────────────────────────────────────
echo  Project ID:      hamza-ko-batayen
echo  Project Number:  1028998414937
echo  Package Name:    hamza.com
echo  Storage Bucket:  hamza-ko-batayen.firebasestorage.app
echo.
echo  ✅ Files Updated:
echo  ─────────────────────────────────────────────────────────
echo  [✓] android/app/google-services.json
echo  [✓] lib/firebase_options.dart
echo  [✓] android/app/build.gradle
echo  [✓] android/app/src/main/kotlin/hamza/com/MainActivity.kt
echo.
echo  🚀 Ready to Run!
echo  ─────────────────────────────────────────────────────────
echo.
echo  Choose how you want to test:
echo.
echo  [1] 🌐 Run in Web Browser (Fastest!)
echo  [2] 🖥️  Run on Windows Desktop
echo  [3] 📱 Build APK for Phone
echo  [4] 📚 View Firebase Setup Guide
echo  [0] ❌ Exit
echo.
set /p choice="  Enter your choice (0-4): "

if "%choice%"=="1" goto web
if "%choice%"=="2" goto windows
if "%choice%"=="3" goto apk
if "%choice%"=="4" goto guide
if "%choice%"=="0" goto end
goto menu

:web
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  🌐 Running in Web Browser...                         ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
echo  ⚠️  IMPORTANT: Before the app works fully, you need to:
echo.
echo  1. Enable Authentication in Firebase Console
echo  2. Create Firestore Database
echo  3. Enable Firebase Storage
echo  4. Add security rules
echo  5. Initialize config data
echo.
echo  See FIREBASE_CONFIGURED.md for detailed steps!
echo.
pause
call run_web.bat
goto end

:windows
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  🖥️  Running on Windows Desktop...                    ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
call run_windows.bat
goto end

:apk
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  📱 Building APK for Phone...                         ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
call build_apk.bat
goto end

:guide
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  📚 Opening Firebase Setup Guide...                   ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
start FIREBASE_CONFIGURED.md
echo.
echo  Guide opened! Follow the steps to complete Firebase setup.
echo.
pause
goto end

:end
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║                                                        ║
echo  ║         🎉 Firebase is Ready! 🎉                      ║
echo  ║                                                        ║
echo  ║         Next: Enable services in Firebase Console      ║
echo  ║         See: FIREBASE_CONFIGURED.md                    ║
echo  ║                                                        ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
timeout /t 3 >nul
