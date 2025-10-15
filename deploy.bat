@echo off
title USB Physical Security - Deployment Script
echo ================================================================
echo USB Physical Security - Clean Deployment Package
echo ================================================================
echo.

REM Create deployment directory
if not exist ".\deployment" mkdir ".\deployment"
if not exist ".\deployment\dist" mkdir ".\deployment\dist"

echo Preparing optimized deployment package...
echo.

REM Copy essential files to deployment directory
echo [1/5] Copying main executable...
copy ".\dist\USB_Physical_Security.exe" ".\deployment\dist\" >nul 2>&1

echo [2/5] Copying source files...
copy ".\usb_physical_security.py" ".\deployment\" >nul 2>&1
copy ".\performance_config.py" ".\deployment\" >nul 2>&1

echo [3/5] Copying documentation...
copy ".\Project_info.html" ".\deployment\" >nul 2>&1
copy ".\README.md" ".\deployment\" >nul 2>&1
copy ".\requirements.txt" ".\deployment\" >nul 2>&1

echo [4/5] Copying helper scripts...
copy ".\build_exe.bat" ".\deployment\" >nul 2>&1
copy ".\run_as_admin.bat" ".\deployment\" >nul 2>&1

REM Create log files with proper headers
echo [5/5] Creating helper files...

REM Create optimized run_as_admin.bat for the executable
echo @echo off > ".\deployment\run_as_admin.bat"
echo title USB Physical Security - Admin Launcher >> ".\deployment\run_as_admin.bat"
echo echo Starting USB Physical Security as Administrator... >> ".\deployment\run_as_admin.bat"
echo echo. >> ".\deployment\run_as_admin.bat"
echo if exist "dist\USB_Physical_Security.exe" ( >> ".\deployment\run_as_admin.bat"
echo     powershell -Command "Start-Process 'dist\USB_Physical_Security.exe' -Verb RunAs" >> ".\deployment\run_as_admin.bat"
echo ) else ( >> ".\deployment\run_as_admin.bat"
echo     echo ERROR: USB_Physical_Security.exe not found in dist folder! >> ".\deployment\run_as_admin.bat"
echo     pause >> ".\deployment\run_as_admin.bat"
echo ) >> ".\deployment\run_as_admin.bat"

echo ================================================================
echo CLEAN DEPLOYMENT PACKAGE READY
echo ================================================================
echo.
echo Location: %CD%\deployment\
echo.
echo Optimized Contents:
echo - dist/USB_Physical_Security.exe   (🎯 MAIN APPLICATION)
echo - usb_physical_security.py         (Source code)
echo - performance_config.py            (Configuration)
echo - Project_info.html               (Project documentation)
echo - README.md                       (Usage guide)
echo - requirements.txt                (Dependencies info)
echo - build_exe.bat                   (Build script)
echo - run_as_admin.bat               (Admin launcher)
echo.
echo 🚀 RECOMMENDED USAGE:
echo 1. Navigate to dist/ folder
echo 2. Right-click USB_Physical_Security.exe
echo 3. Select 'Run as administrator'
echo.
echo 🛠️ ALTERNATIVE OPTIONS:
echo - Use run_as_admin.bat helper script
echo - Run from source: python usb_physical_security.py
echo.
echo ⚡ KEY FEATURES:
echo - Self-contained executable (no Python required)
echo - Dynamic script generation
echo - Automatic file creation
echo - Comprehensive error handling
echo.
echo 🔐 SECURITY:
echo - Default password: 'admin123'
echo - Administrator privileges required
echo - Complete activity logging

explorer ".\deployment"
