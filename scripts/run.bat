@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..") do set "PROJECT_DIR=%%~fI"

if not exist "%PROJECT_DIR%\backend\venv\Scripts\activate.bat" (
    echo ERROR: backend\venv not found. Run scripts\install.bat first.
    pause
    exit /b 1
)

echo ==========================================
echo  Starting YashYT...
echo ==========================================

start "YashYT Backend" /D "%PROJECT_DIR%\backend" cmd /k "call venv\Scripts\activate.bat && uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload"

timeout /t 2 /nobreak >nul

start "YashYT Frontend" /D "%PROJECT_DIR%\frontend" cmd /k "npm run dev -- --host 0.0.0.0"

echo.
echo ==========================================
echo  YashYT is Running
echo ==========================================
echo  Local:   http://localhost:5173
echo  Backend: http://127.0.0.1:8000
echo  Close the backend/frontend windows to stop.
echo ==========================================
