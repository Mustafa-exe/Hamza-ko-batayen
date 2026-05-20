@echo off
echo ========================================
echo  Hamza Ko Batayen - Windows Desktop
echo ========================================
echo.

echo [1/4] Enabling Windows desktop support...
call flutter config --enable-windows-desktop

echo.
echo [2/4] Cleaning previous builds...
call flutter clean

echo.
echo [3/4] Getting dependencies...
call flutter pub get

echo.
echo [4/4] Running app on Windows...
echo.
echo ========================================
echo  App will open as Windows application
echo  Press 'r' for hot reload
echo  Press 'q' to quit
echo ========================================
echo.

call flutter run -d windows

pause
