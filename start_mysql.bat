@echo off
echo Starting MySQL Service...
echo.
net start MySQL80
if errorlevel 1 (
    echo.
    echo MySQL Service start failed. Trying alternative method...
    echo.
    sc start MySQL80
    if errorlevel 1 (
        echo.
        echo Service start failed. Please check:
        echo 1. MySQL Server is properly installed
        echo 2. Run this script as Administrator
        echo 3. Check Windows Event Viewer for errors
        echo.
        pause
    ) else (
        echo MySQL Service started successfully!
        pause
    )
) else (
    echo MySQL Service started successfully!
    pause
)