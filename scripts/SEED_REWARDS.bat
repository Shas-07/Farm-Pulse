@echo off
title Seed Default Rewards
color 0B

echo ========================================
echo Seeding Default Rewards
echo ========================================
echo.

cd /d "%~dp0backend"

if not exist "seed_rewards.py" (
    echo ERROR: seed_rewards.py not found!
    pause
    exit /b 1
)

echo Running seed script...
echo.

python seed_rewards.py

if errorlevel 1 (
    echo.
    echo ERROR: Failed to seed rewards
    pause
    exit /b 1
)

echo.
echo ========================================
echo Rewards seeded successfully!
echo ========================================
echo.
pause

