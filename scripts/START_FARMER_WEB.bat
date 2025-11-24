@echo off
title FarmPulse Farmer Web App
color 0B

echo ========================================
echo Starting FarmPulse Farmer Web App
echo ========================================
echo.

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%farmer-web"

if not exist "package.json" (
    echo ERROR: package.json not found in farmer-web directory!
    echo Current directory: %CD%
    pause
    exit /b 1
)

echo Current directory: %CD%
echo.

REM Check if node_modules exists
if not exist "node_modules" (
    echo node_modules not found. Installing dependencies...
    echo This may take a few minutes...
    echo.
    call npm install
    if errorlevel 1 (
        echo.
        echo ERROR: Failed to install dependencies!
        pause
        exit /b 1
    )
    echo.
    echo Dependencies installed successfully!
    echo.
)

echo Starting farmer web app...
echo.
echo ========================================
echo Farmer Web App will run on: http://localhost:3001
echo ========================================
echo.
echo Press Ctrl+C to stop the server
echo.

call npm run dev

if errorlevel 1 (
    echo.
    echo ========================================
    echo ERROR: Failed to start farmer web app!
    echo ========================================
    echo.
    echo Possible issues:
    echo 1. Node.js not installed
    echo 2. Dependencies not installed (run: npm install)
    echo 3. Port 3001 already in use
    echo.
    pause
)

