@echo off
title Complete Rewards Setup
color 0A

echo ========================================
echo Complete Rewards Setup
echo ========================================
echo.
echo This script will:
echo 1. Verify MongoDB connection
echo 2. Seed all 8 predefined rewards
echo 3. Verify rewards are stored correctly
echo 4. Show you what to do next
echo.

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%backend"

if not exist "force_seed_rewards.py" (
    echo ERROR: force_seed_rewards.py not found!
    pause
    exit /b 1
)

echo Step 1: Seeding 8 predefined rewards...
echo.
python force_seed_rewards.py

if errorlevel 1 (
    echo.
    echo ========================================
    echo ERROR: Failed to seed rewards
    echo ========================================
    echo.
    echo Troubleshooting steps:
    echo 1. Make sure MongoDB is running
    echo    - Check MongoDB Compass is open, OR
    echo    - MongoDB service is running
    echo.
    echo 2. Check backend/.env file exists with:
    echo    MONGO_URI=mongodb://localhost:27017
    echo    MONGO_DB_NAME=farmpulse
    echo.
    echo 3. Try opening MongoDB Compass:
    echo    - Connect to: mongodb://localhost:27017
    echo    - Check if farmpulse database exists
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo ✅ Setup Complete!
echo ========================================
echo.
echo The 8 predefined rewards are now in MongoDB:
echo.
echo 1. Subsidy on Seeds (100 points)
echo 2. Fertilizer Coupon (150 points)
echo 3. Pesticide Discount (200 points)
echo 4. Equipment Rental Voucher (300 points)
echo 5. Soil Testing Service (250 points)
echo 6. Crop Insurance Discount (400 points)
echo 7. Irrigation System Consultation (350 points)
echo 8. Organic Certification Support (500 points)
echo.
echo ========================================
echo Next Steps:
echo ========================================
echo.
echo 1. Make sure backend server is running:
echo    - If not running: cd backend ^&^& python main.py
echo    - If already running: Restart it (Ctrl+C then restart)
echo.
echo 2. Make sure you're logged in to the web app
echo    - Go to: http://localhost:3001/login
echo    - Login with your credentials
echo.
echo 3. Go to Rewards page:
echo    - Navigate to: http://localhost:3001/rewards
echo    - You should see all 8 rewards!
echo.
echo 4. Verify in MongoDB Compass (optional):
echo    - Connect to: mongodb://localhost:27017
echo    - Database: farmpulse
echo    - Collection: rewards
echo    - Should see 8 documents
echo.
echo ========================================
pause

