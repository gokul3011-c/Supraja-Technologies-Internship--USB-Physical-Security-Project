# USB Physical Security - Enhanced Version

A professional Windows application for managing USB port security with enhanced features and robust error handling.

## 🚀 Key Features

- **USB Port Management**: Enable/disable USB storage devices with one click
- **Self-Contained Executable**: No installation required - just run the .exe file
- **Password Protection**: Secure operations (Default password: `admin123`)
- **Real-time Status Monitoring**: Live USB port status display
- **Comprehensive Logging**: Complete activity tracking with timestamps
- **Dynamic Script Generation**: Automatically creates required batch/PowerShell files
- **Professional UI**: Modern interface with hover effects and animations
- **Administrator Privilege Management**: Automatic detection and elevation
- **Fallback Systems**: Multiple execution methods for maximum compatibility

## 📁 Project Structure (Optimized)

```
USB Project/
├── dist/
│   └── USB_Physical_Security.exe  # 🎯 MAIN APPLICATION (Run this!)
├── usb_physical_security.py       # Source code (for developers)
├── performance_config.py           # Configuration settings
├── Project_info.html              # Project documentation
├── README.md                      # This documentation
├── requirements.txt               # Python dependencies
├── build_exe.bat                  # Build script (for developers)
├── deploy.bat                     # Deployment helper
├── run_as_admin.bat              # Admin launcher helper
└── *.log                         # Application logs (auto-generated)
```

## 🚀 Quick Start (For End Users)

### Method 1: Direct Run (Recommended)
1. Navigate to the `dist/` folder
2. Right-click on `USB_Physical_Security.exe`
3. Select **"Run as administrator"**
4. Use the GUI to manage USB ports

### Method 2: Using Helper Script
1. Double-click `run_as_admin.bat` in the root folder
2. The application will start with proper privileges

## 🔐 Usage Instructions

### Main Operations

#### Enable USB Ports
1. Click **"🔓 Enable USB Ports"**
2. Enter password: `admin123`
3. Click **"🔓 Verify"**
4. Wait for success confirmation

#### Disable USB Ports  
1. Click **"🔒 Disable USB Ports"**
2. Enter password: `admin123`
3. Click **"🔓 Verify"**
4. Wait for success confirmation

#### View Activity Logs
1. Click **"📊 View Activity Logs"**
2. Browse through complete USB activity history
3. Use refresh button to update logs

#### Project Information
1. Click **"📋 Project Info"**
2. View detailed project documentation in your browser

### Status Indicators
- 🟢 **ENABLED**: USB storage devices are accessible
- 🔴 **DISABLED**: USB storage devices are blocked  
- 🟡 **REQUIRES ADMIN**: Administrator privileges needed
- 🔴 **ERROR**: Operation failed

## 🔧 For Developers

### Development Setup
1. Install Python 3.7+
2. Install dependencies: `pip install -r requirements.txt`
3. Run from source: `python usb_physical_security.py`

### Building Executable
1. Run `build_exe.bat`
2. Find executable in `dist/` folder

### Configuration
- Edit `performance_config.py` to customize behavior
- Modify password in source code for production use

## 🛠️ Troubleshooting

### Common Issues

#### "Administrator Privileges Required"
**Solution**: Always right-click the executable and select "Run as administrator"

#### "Operation Failed"
**Solutions**:
- Ensure running with administrator privileges
- Check Windows Defender/Antivirus exclusions
- Verify no Group Policy restrictions
- Try restarting as administrator

#### Application Won't Start
**Solutions**:
- Use `run_as_admin.bat` helper script
- Check antivirus hasn't quarantined the file
- Ensure Windows Defender exclusions are set

### Advanced Troubleshooting

#### Registry Access Issues
1. Check Group Policy settings
2. Verify corporate security policies allow registry modifications
3. Ensure Windows is up to date

#### Antivirus Interference
1. Add the entire `USB Project` folder to antivirus exclusions
2. Check antivirus logs for blocked operations
3. Temporarily disable real-time protection for testing

## 🔒 Security Features

- **Password Protection**: All USB operations require authentication
- **Attempt Limiting**: Maximum 3 password attempts per session
- **Session Security**: Password verification for each operation
- **Complete Audit Trail**: All actions logged with user and timestamp
- **Automatic Privilege Detection**: Prompts for administrator access when needed
- **Dynamic File Creation**: Scripts generated on-demand to prevent tampering

## 📊 Logging

Activity logs are automatically maintained in `usb_physical_security.log`:
- **Date/Time**: When the operation occurred
- **Action**: Enable/Disable operation performed
- **Username**: Windows user who performed the action
- **Status**: Success/failure with detailed information
- **Method**: Execution method used (PowerShell/Batch/Registry)

## 📋 System Requirements

- **OS**: Windows 10/11 (64-bit recommended)
- **Privileges**: Administrator access required
- **Dependencies**: None (self-contained executable)
- **Storage**: Minimal (~15MB for executable)

## 🚨 Important Notes

### What This Application Controls
- ✅ **USB Storage Devices**: Flash drives, external hard drives, SD cards
- ❌ **USB Input Devices**: Keyboards, mice, webcams (remain functional)

### Security Considerations
- Always run with administrator privileges
- Change default password for production environments
- Monitor logs for unauthorized access attempts
- Keep application in a secure directory

## 📝 Version Information

**Current Version**: Enhanced v2.0
- Self-contained executable
- Dynamic script generation
- Improved error handling
- Comprehensive logging
- Professional UI with modern design
- Multiple fallback execution methods

## ⚠️ Disclaimer

This application modifies Windows registry settings. Use responsibly and ensure proper backups. Test in a controlled environment before production deployment.

---

**USB Physical Security - Enhanced Version**  
*Professional USB Port Management for Windows*  
*Developed for Cyber Security Applications*
