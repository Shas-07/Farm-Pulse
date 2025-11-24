@echo off
echo ========================================
echo Starting FarmPulse - Complete Project
echo ========================================
echo.

echo [1/3] Starting Backend API...
start "Backend API" cmd /k "cd backend && python main.py"
timeout /t 3 /nobreak >nul

echo [2/3] Starting Farmer Web App...
start "Farmer Web App" cmd /k "cd farmer-web && npm run dev"
timeout /t 3 /nobreak >nul

echo [3/3] Starting Admin Dashboard...
start "Admin Dashboard" cmd /k "cd admin-dashboard && npm run dev"
timeout /t 2 /nobreak >nul

echo.
echo ========================================
echo All services starting!
echo ========================================
echo.
echo Access URLs:
echo   - Farmer App:    http://localhost:3001
echo   - Admin Dashboard: http://localhost:3000
echo   - Backend API:   http://localhost:8000
echo   - API Docs:      http://localhost:8000/docs
echo.
echo Press any key to exit...
pause >nul

