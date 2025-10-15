@echo off
title Building USB Physical Security Executable
echo ================================================================
echo USB Physical Security - Build Executable Script
echo ================================================================
echo.

REM Check if Python is available
py --version >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.7+ and try again.
    pause
    exit /b 1
)

REM Check if PyInstaller is available
py -m pip show pyinstaller >nul 2>&1
if %errorLevel% neq 0 (
    echo PyInstaller is not installed. Installing now...
    py -m pip install pyinstaller
    if %errorLevel% neq 0 (
        echo ERROR: Failed to install PyInstaller
        pause
        exit /b 1
    )
)

echo Building executable from usb_physical_security.py...
echo.

REM Create executable with PyInstaller
py -m PyInstaller ^
    --onefile ^
    --windowed ^
    --name "USB_Physical_Security" ^
    --icon=NONE ^
    --add-data "block_usb.bat;." ^
    --add-data "unblock_usb.bat;." ^
    --add-data "block_usb.ps1;." ^
    --add-data "unblock_usb.ps1;." ^
    --add-data "project_info.html;." ^
    --add-data "performance_config.py;." ^
    --distpath "./dist" ^
    --workpath "./build" ^
    --specpath "./build" ^
    usb_physical_security.py

if %errorLevel% equ 0 (
    echo.
    echo ================================================================
    echo SUCCESS: Executable created successfully!
    echo ================================================================
    echo.
    echo Location: %CD%\dist\USB_Physical_Security.exe
    echo.
    echo You can now run the executable without Python installed.
    echo The executable includes all necessary dependencies.
    echo.
    echo Files included in the executable:
    echo - Main application (usb_physical_security.py)
    echo - Batch files (block_usb.bat, unblock_usb.bat)
    echo - PowerShell scripts (block_usb.ps1, unblock_usb.ps1)
    echo - Project information (project_info.html)
    echo - Performance configuration (performance_config.py)
    echo.
    echo IMPORTANT: The executable must still be run as Administrator
    echo to modify USB port settings.
    echo.
) else (
    echo.
    echo ================================================================
    echo ERROR: Failed to create executable
    echo ================================================================
    echo.
    echo Please check the error messages above and try again.
    echo Common solutions:
    echo - Make sure all Python files are in the current directory
    echo - Check that you have write permissions to the current directory
    echo - Ensure no antivirus software is blocking the build process
    echo.
)

echo Press any key to exit...
pause >nul
