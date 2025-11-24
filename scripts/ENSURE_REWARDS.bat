@echo off
title Ensure 8 Rewards Are Seeded
color 0A

echo ========================================
echo Ensure 8 Rewards Are Seeded
echo ========================================
echo.
echo This will ensure all 8 predefined rewards
echo are stored in MongoDB and visible on the page.
echo.

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%backend"

if not exist "force_seed_rewards.py" (
    echo ERROR: force_seed_rewards.py not found!
    pause
    exit /b 1
)

echo Running force seed to ensure 8 rewards are in database...
echo.

python force_seed_rewards.py

if errorlevel 1 (
    echo.
    echo ERROR: Failed to seed rewards
    echo.
    echo Troubleshooting:
    echo 1. Make sure MongoDB is running
    echo 2. Check MongoDB connection in backend/.env
    echo 3. Try opening MongoDB Compass to verify connection
    pause
    exit /b 1
)

echo.
echo ========================================
echo ✅ Rewards seeding completed!
echo ========================================
echo.
echo IMPORTANT: Restart your backend server now!
echo.
echo Steps:
echo 1. Stop backend (Ctrl+C if running)
echo 2. Start backend again
echo 3. Refresh rewards page in browser (F5)
echo 4. You should see all 8 rewards!
echo.
pause

