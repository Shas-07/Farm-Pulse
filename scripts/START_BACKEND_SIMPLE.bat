@echo off
title FarmPulse Backend Server
color 0A

echo ========================================
echo Starting FarmPulse Backend
echo ========================================
echo.

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%backend"

if not exist "main.py" (
    echo ERROR: main.py not found in backend directory!
    echo Current directory: %CD%
    pause
    exit /b 1
)

echo Current directory: %CD%
echo.
echo Starting backend server...
echo.
echo ========================================
echo Backend will run on: http://localhost:8000
echo API Docs: http://localhost:8000/docs
echo Health Check: http://localhost:8000/health
echo ========================================
echo.
echo Press Ctrl+C to stop the server
echo.

python main.py

if errorlevel 1 (
    echo.
    echo ========================================
    echo ERROR: Backend failed to start!
    echo ========================================
    echo.
    echo Possible issues:
    echo 1. Python not installed or not in PATH
    echo 2. Dependencies not installed (run: pip install -r requirements.txt)
    echo 3. MongoDB not running
    echo 4. Port 8000 already in use
    echo.
    pause
)

