@echo off
title Force Seed Rewards
color 0C

echo ========================================
echo FORCE SEED REWARDS
echo ========================================
echo.
echo WARNING: This will DELETE all existing rewards
echo and re-seed with default rewards!
echo.
echo Press Ctrl+C to cancel, or any key to continue...
pause >nul

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%backend"

if not exist "force_seed_rewards.py" (
    echo ERROR: force_seed_rewards.py not found!
    pause
    exit /b 1
)

echo.
echo Running force seed...
echo.

python force_seed_rewards.py

if errorlevel 1 (
    echo.
    echo ERROR: Force seed failed
    pause
    exit /b 1
)

echo.
echo ========================================
echo Force seed completed!
echo ========================================
echo.
echo IMPORTANT: Restart backend now!
echo.
pause

