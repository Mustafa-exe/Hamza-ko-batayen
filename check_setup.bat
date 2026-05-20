@echo off
echo ========================================
echo  Hamza Ko Batayen - Setup Checker
echo ========================================
echo.

echo Checking Flutter installation...
call flutter --version
echo.

echo ========================================
echo Checking Flutter Doctor...
echo ========================================
call flutter doctor
echo.

echo ========================================
echo Checking available devices...
echo ========================================
call flutter devices
echo.

echo ========================================
echo Checking dependencies...
echo ========================================
call flutter pub get
echo.

echo ========================================
echo  SETUP CHECK COMPLETE!
echo ========================================
echo.
echo If you see any issues above, please fix them first.
echo.
echo Ready to run? Choose an option:
echo 1. Run in Web Browser (run_web.bat)
echo 2. Run on Windows Desktop (run_windows.bat)
echo 3. Build APK for phone (build_apk.bat)
echo.

pause
