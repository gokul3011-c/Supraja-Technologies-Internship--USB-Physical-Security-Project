@echo off
title USB Physical Security - Administrator Launcher
echo ================================================================
echo           USB Physical Security - Admin Launcher
echo ================================================================
echo.
echo This launcher will start the USB Physical Security application
echo with administrator privileges using the best available method.
echo.
echo Note: You may be prompted by Windows UAC to allow admin access.
echo.

REM Try to run the executable first (preferred method)
if exist "dist\USB_Physical_Security.exe" (
    echo [Method 1] Starting executable with admin privileges...
    echo.
    powershell -Command "Start-Process 'dist\USB_Physical_Security.exe' -Verb RunAs -WorkingDirectory '%~dp0'"
    
    if %errorLevel% equ 0 (
        echo ✅ Application started successfully!
        echo The USB Physical Security application is now running.
    ) else (
        echo ❌ Failed to start executable. Trying Python method...
        goto TryPython
    )
) else (
    echo Executable not found. Trying Python method...
    goto TryPython
)
goto End

:TryPython
if exist "usb_physical_security.py" (
    echo [Method 2] Starting Python script with admin privileges...
    echo.
    powershell -Command "Start-Process python -ArgumentList 'usb_physical_security.py' -Verb RunAs -WorkingDirectory '%~dp0'"
    
    if %errorLevel% equ 0 (
        echo ✅ Python application started successfully!
    ) else (
        echo ❌ Failed to start Python script.
        goto ShowAlternatives
    )
) else (
    echo Python script not found.
    goto ShowAlternatives
)
goto End

:ShowAlternatives
echo.
echo ================================================================
echo              ALTERNATIVE METHODS
echo ================================================================
echo.
echo Please try one of these manual methods:
echo.
echo 📁 METHOD 1 (Recommended):
echo 1. Navigate to the 'dist' folder
echo 2. Right-click 'USB_Physical_Security.exe'
echo 3. Select 'Run as administrator'
echo.
echo 🐍 METHOD 2 (Python):
echo 1. Right-click 'usb_physical_security.py'
echo 2. Select 'Run as administrator'
echo.
echo 💻 METHOD 3 (Command Line):
echo 1. Open PowerShell as administrator
echo 2. Navigate to this folder
echo 3. Run: .\dist\USB_Physical_Security.exe
echo.
echo ================================================================

:End
echo.
echo Launcher completed. Press any key to exit...
pause >nul
