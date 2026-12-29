@echo off
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..") do set "PROJECT_DIR=%%~fI"

echo ==========================================
echo  YashYT - Installing Dependencies (Windows)
echo ==========================================

where python >nul 2>nul
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH.
    pause
    exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
    echo ERROR: Node.js / npm is not installed or not in PATH.
    pause
    exit /b 1
)

if not exist "%PROJECT_DIR%\downloads" mkdir "%PROJECT_DIR%\downloads"
if not exist "%PROJECT_DIR%\temp" mkdir "%PROJECT_DIR%\temp"

echo Creating Python virtual environment in backend\venv...
cd /d "%PROJECT_DIR%\backend"
python -m venv venv
call venv\Scripts\activate.bat
python -m pip install --upgrade pip
pip install -r requirements.txt

echo Installing frontend dependencies...
cd /d "%PROJECT_DIR%\frontend"
call npm install

echo.
echo ==========================================
echo  Installation Complete!
echo  Run scripts\run.bat to start the app.
echo ==========================================
pause
