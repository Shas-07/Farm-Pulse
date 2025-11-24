@echo off
title Fix Rewards Active Status
color 0B

echo ========================================
echo Fix Rewards Active Status
echo ========================================
echo.
echo This will ensure all rewards have is_active: True
echo.

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%backend"

if not exist "fix_rewards_active.py" (
    echo ERROR: fix_rewards_active.py not found!
    pause
    exit /b 1
)

echo Running fix script...
echo.

python fix_rewards_active.py

if errorlevel 1 (
    echo.
    echo ERROR: Fix failed
    pause
    exit /b 1
)

echo.
echo ========================================
echo Fix completed!
echo ========================================
echo.
echo IMPORTANT: Restart backend now!
echo.
pause

