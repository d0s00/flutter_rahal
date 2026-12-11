@echo off
setlocal enabledelayedexpansion
title Rahal Flutter App Launcher

cd /d "%~dp0flutter_rahal\rahal"
if errorlevel 1 (
    echo [ERROR] Could not find flutter_rahal\rahal directory.
    pause
    exit /b 1
)

set "LIVE_API_URL=https://rahal-production-ff4ba729.up.railway.app/api/v1"
set "CUSTOM_URL="
set "API_DEFINE=--dart-define=API_BASE_URL=%LIVE_API_URL%"
set "FIREBASE_DEFINE="
if exist ".env.firebase" (
    set "FIREBASE_DEFINE=--dart-define-from-file=.env.firebase"
)

:MENU
cls
echo ========================================================
echo           Rahal (رحال) - Flutter App Launcher
echo ========================================================
echo.
echo   1. Run on Chrome (Web Browser - Online Backend)
echo   2. Run on Android Emulator / Connected Mobile
echo   3. Run on Windows Desktop
echo   4. Set Custom Backend URL (Default: Railway Live)
echo   0. Exit
echo.
if defined CUSTOM_URL (
    echo   [Active Backend]: %CUSTOM_URL%
) else (
    echo   [Active Backend]: %LIVE_API_URL% ^(Online Live^)
)
echo.
set /p "CHOICE=Choose an option (0-4): "

if "%CHOICE%"=="1" goto RUN_CHROME
if "%CHOICE%"=="2" goto RUN_ANDROID
if "%CHOICE%"=="3" goto RUN_WINDOWS
if "%CHOICE%"=="4" goto SET_API
if "%CHOICE%"=="0" exit /b 0
goto MENU

:SET_API
echo.
echo Current Default: %LIVE_API_URL%
echo Example Local:   http://localhost:3000/api/v1
set /p "INPUT_URL=Enter API_BASE_URL (leave empty to reset to Railway Live): "
if "%INPUT_URL%"=="" (
    set "CUSTOM_URL="
    set "API_DEFINE=--dart-define=API_BASE_URL=%LIVE_API_URL%"
) else (
    set "CUSTOM_URL=%INPUT_URL%"
    set "API_DEFINE=--dart-define=API_BASE_URL=%INPUT_URL%"
)
goto MENU

:RUN_CHROME
echo.
set "CHROME_API_DEFINE=%API_DEFINE%"
if not defined CUSTOM_URL (
    echo [1/3] Starting local CORS bridge on http://127.0.0.1:8787 -> Railway Live...
    netstat -ano | findstr ":8787 " | findstr "LISTENING" >nul
    if errorlevel 1 (
        start "Rahal Web CORS Bridge" /min node "%~dp0flutter_rahal\rahal\tool\web_cors_proxy.mjs"
        timeout /t 2 /nobreak >nul
    )
    set "CHROME_API_DEFINE=--dart-define=API_BASE_URL=http://127.0.0.1:8787/api/v1"
) else (
    echo [1/3] Using custom backend URL: %CUSTOM_URL%
)
echo [2/3] Ensuring Flutter packages are up to date...
call flutter pub get
echo [3/3] Launching Rahal on Google Chrome (Release Mode)...
call flutter run -d chrome --release %CHROME_API_DEFINE% %FIREBASE_DEFINE%
pause
goto MENU

:RUN_ANDROID
echo.
echo [1/3] Checking connected Android devices / emulators...
call flutter devices | findstr /i "android" >nul
if errorlevel 1 (
    echo.
    echo No running Android emulator or phone detected.
    echo Available Android Studio emulators:
    call flutter emulators
    echo.
    set /p "EMU_ID=Enter emulator ID to launch (or press Enter to go back): "
    if "!EMU_ID!"=="" goto MENU
    echo Launching emulator !EMU_ID!...
    start "" flutter emulators --launch "!EMU_ID!"
    echo Waiting 20 seconds for Android emulator to boot...
    timeout /t 20 /nobreak >nul
)
echo [2/3] Ensuring Flutter packages are up to date...
call flutter pub get
echo [3/3] Launching Rahal on Android...
call flutter run %API_DEFINE% %FIREBASE_DEFINE%
pause
goto MENU

:RUN_WINDOWS
echo.
echo [1/2] Ensuring Flutter packages are up to date...
call flutter pub get
echo [2/2] Launching Rahal on Windows Desktop...
call flutter run -d windows %API_DEFINE%
pause
goto MENU
