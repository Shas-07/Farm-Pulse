@echo off
echo ========================================
echo Restarting FarmPulse Backend
echo ========================================
echo.

REM Change to backend directory
cd /d "%~dp0backend"
if errorlevel 1 (
    echo Error: Could not change to backend directory
    echo Make sure you're running this from the project root
    pause
    exit /b 1
)

echo Current directory: %CD%
echo.

echo Stopping any existing backend processes...
taskkill /F /IM python.exe /FI "WINDOWTITLE eq *main.py*" 2>nul
timeout /t 1 /nobreak >nul

echo.
echo Starting backend server...
echo.
echo Backend will run on: http://localhost:8000
echo API Docs will be at: http://localhost:8000/docs
echo.
echo Press Ctrl+C to stop the server
echo.

python main.py
if errorlevel 1 (
    echo.
    echo Error: Failed to start backend
    echo Make sure you're in the backend directory and main.py exists
    pause
)

