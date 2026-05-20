@echo off
echo ========================================
echo  Hamza Ko Batayen - Web Testing
echo ========================================
echo.

echo [1/4] Enabling web support...
call flutter config --enable-web

echo.
echo [2/4] Cleaning previous builds...
call flutter clean

echo.
echo [3/4] Getting dependencies...
call flutter pub get

echo.
echo [4/4] Running app in Chrome...
echo.
echo ========================================
echo  App will open in Chrome browser
echo  Press 'r' for hot reload
echo  Press 'q' to quit
echo ========================================
echo.

call flutter run -d chrome

pause
