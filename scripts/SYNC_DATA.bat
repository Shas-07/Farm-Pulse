@echo off
title FarmPulse Data Sync Mediator
color 0B

echo ========================================
echo FarmPulse Data Sync Mediator
echo ========================================
echo.
echo This script will:
echo 1. Verify all MongoDB collections
echo 2. Sync rewards if needed
echo 3. Verify all data is saved correctly
echo 4. Create indexes for better performance
echo 5. Generate summary report
echo.
echo ========================================
echo.

cd /d "%~dp0backend"

if not exist "data_sync_mediator.py" (
    echo ERROR: data_sync_mediator.py not found!
    pause
    exit /b 1
)

echo Running data sync mediator...
echo.

python data_sync_mediator.py

if errorlevel 1 (
    echo.
    echo ERROR: Data sync failed
    pause
    exit /b 1
)

echo.
echo ========================================
echo Data sync completed!
echo ========================================
echo.
echo Next steps:
echo 1. Open MongoDB Compass
echo 2. Connect to: mongodb://localhost:27017
echo 3. Select database: farmpulse
echo 4. Browse collections to see your data!
echo.
pause

