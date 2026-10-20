@echo off
setlocal EnableExtensions
title YouTube Media Downloader Launcher

set "PROJECT_DIR=%~dp0"
set "BACKEND_DIR=%PROJECT_DIR%backend"
set "FRONTEND_DIR=%PROJECT_DIR%frontend"
set "PYTHON_EXE=%BACKEND_DIR%\venv\Scripts\python.exe"

echo ==========================================
echo   YouTube Media Downloader - Windows
echo ==========================================
echo Project: "%PROJECT_DIR%"
echo.

if not exist "%BACKEND_DIR%\app\main.py" (
    echo ERROR: Could not find "%BACKEND_DIR%\app\main.py"
    echo Put this BAT file in the project root beside backend and frontend.
    pause
    exit /b 1
)

if not exist "%BACKEND_DIR%\requirements.txt" (
    echo ERROR: Missing backend\requirements.txt
    pause
    exit /b 1
)

if not exist "%FRONTEND_DIR%\package.json" (
    echo ERROR: Missing frontend\package.json
    pause
    exit /b 1
)

where python >nul 2>nul
if errorlevel 1 (
    echo ERROR: Python was not found in PATH.
    pause
    exit /b 1
)

where node >nul 2>nul
if errorlevel 1 (
    echo ERROR: Node.js was not found in PATH.
    pause
    exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
    echo ERROR: npm was not found in PATH.
    pause
    exit /b 1
)

echo [1/5] Checking FFmpeg...
where ffmpeg >nul 2>nul
if errorlevel 1 (
    echo WARNING: FFmpeg is not in PATH. Merging separate audio/video streams may fail.
    echo Install with: winget install --id Gyan.FFmpeg -e
) else (
    echo FFmpeg found.
)

echo.
echo [2/5] Preparing backend virtual environment...
if not exist "%PYTHON_EXE%" (
    python -m venv "%BACKEND_DIR%\venv"
    if errorlevel 1 (
        echo ERROR: Failed to create backend virtual environment.
        pause
        exit /b 1
    )
)

echo.
echo [3/5] Installing/verifying backend requirements...
"%PYTHON_EXE%" -m pip install -r "%BACKEND_DIR%\requirements.txt"
if errorlevel 1 (
    echo ERROR: Backend dependencies failed to install.
    pause
    exit /b 1
)

echo.
echo [4/5] Installing/verifying frontend dependencies...
pushd "%FRONTEND_DIR%"
if not exist "node_modules\.bin\vite.cmd" (
    echo Vite is missing. Running npm install...
    call npm install
    if errorlevel 1 (
        popd
        echo ERROR: npm install failed. Check the messages above.
        pause
        exit /b 1
    )
)
if not exist "node_modules\.bin\vite.cmd" (
    popd
    echo ERROR: Vite is still missing after npm install.
    echo Check frontend\package.json and npm output.
    pause
    exit /b 1
)
popd

echo.
echo [5/5] Launching servers in separate persistent windows...
start "YouTube Downloader Backend" cmd /k "cd /d ""%BACKEND_DIR%"" && ""%PYTHON_EXE%"" -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload"
timeout /t 3 /nobreak >nul
start "YouTube Downloader Frontend" cmd /k "cd /d ""%FRONTEND_DIR%"" && call npm run dev"

echo.
echo Launcher commands were sent to separate windows.
echo Backend health check: http://127.0.0.1:8000/health
echo Backend API docs:     http://127.0.0.1:8000/docs
echo Frontend:             http://localhost:5173
echo.
echo If the backend does not start, read the error in its own window.
echo Keep both server windows open while using the app.
pause
endlocal
