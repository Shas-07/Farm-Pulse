@echo off
echo ========================================
echo Killing Process on Port 8000
echo ========================================
echo.

echo Finding process using port 8000...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8000 ^| findstr LISTENING') do (
    echo Found process ID: %%a
    echo Killing process...
    taskkill /F /PID %%a 2>nul
    if errorlevel 1 (
        echo Warning: Could not kill process %%a (may already be stopped)
    ) else (
        echo Successfully killed process %%a
    )
)

echo.
echo Waiting 2 seconds for port to be released...
timeout /t 2 /nobreak >nul

echo.
echo Checking if port is free...
netstat -ano | findstr :8000 >nul
if errorlevel 1 (
    echo ✅ Port 8000 is now free!
) else (
    echo ⚠️ Port 8000 may still be in use
    echo Try running this script again
)

echo.
echo ========================================
echo Now you can start the backend:
echo ========================================
echo.
echo Option 1: Double-click START_BACKEND_SIMPLE.bat
echo.
echo Option 2: Run manually:
echo   cd backend
echo   python main.py
echo.
pause

