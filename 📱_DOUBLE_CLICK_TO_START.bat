@echo off
color 0A
title Hamza Ko Batayen - Quick Launcher

:menu
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║                                                        ║
echo  ║         🔥 HAMZA KO BATAYEN 🔥                        ║
echo  ║         حمزہ کو بتائیں                                 ║
echo  ║                                                        ║
echo  ║         Flutter Facility Ticketing System              ║
echo  ║                                                        ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
echo  ┌────────────────────────────────────────────────────────┐
echo  │  QUICK START OPTIONS (No USB Cable Needed!)           │
echo  └────────────────────────────────────────────────────────┘
echo.
echo   [1] 🌐 Run in Web Browser (Fastest - Recommended!)
echo.
echo   [2] 🖥️  Run on Windows Desktop
echo.
echo   [3] 📱 Build APK for Phone
echo.
echo   [4] 🔧 Check Setup / Install Dependencies
echo.
echo   [5] 🔥 Setup Firebase Configuration
echo.
echo   [6] 📚 Open Documentation
echo.
echo   [0] ❌ Exit
echo.
echo  ┌────────────────────────────────────────────────────────┐
echo  │  💡 First time? Choose option 4 to check setup!       │
echo  └────────────────────────────────────────────────────────┘
echo.
set /p choice="  Enter your choice (0-6): "

if "%choice%"=="1" goto web
if "%choice%"=="2" goto windows
if "%choice%"=="3" goto apk
if "%choice%"=="4" goto check
if "%choice%"=="5" goto firebase
if "%choice%"=="6" goto docs
if "%choice%"=="0" goto end
goto menu

:web
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  🌐 Running in Web Browser...                         ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
call run_web.bat
goto menu

:windows
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  🖥️  Running on Windows Desktop...                    ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
call run_windows.bat
goto menu

:apk
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  📱 Building APK for Phone...                         ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
call build_apk.bat
goto menu

:check
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  🔧 Checking Setup...                                 ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
call check_setup.bat
goto menu

:firebase
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  🔥 Setting up Firebase...                            ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
call setup_firebase.bat
goto menu

:docs
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║  📚 Opening Documentation...                          ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
start START_HERE.md
start README.md
echo.
echo  Documentation opened in your default text editor!
echo.
pause
goto menu

:end
cls
echo.
echo  ╔════════════════════════════════════════════════════════╗
echo  ║                                                        ║
echo  ║         Thank you for using Hamza Ko Batayen!         ║
echo  ║                                                        ║
echo  ║         Happy Coding! 🚀                              ║
echo  ║                                                        ║
echo  ╚════════════════════════════════════════════════════════╝
echo.
timeout /t 2 >nul
exit
