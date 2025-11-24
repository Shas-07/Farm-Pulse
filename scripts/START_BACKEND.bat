@echo off
echo ========================================
echo Starting FarmPulse Backend API
echo ========================================
echo.

cd backend

echo Checking dependencies...
python -c "import fastapi" 2>nul
if errorlevel 1 (
    echo Installing dependencies...
    pip install -r requirements.txt
    echo.
)

echo Starting backend server...
echo.
echo Backend will run on: http://localhost:8000
echo API Docs will be at: http://localhost:8000/docs
echo.
echo Press Ctrl+C to stop the server
echo.

python main.py

