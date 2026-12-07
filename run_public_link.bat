@echo off
title Urban Risk Desk - Public Link Generator
cd /d "%~dp0"

echo ============================================
echo  Urban Risk Desk - Public Access Link
echo ============================================
echo.

:: Check if cloudflared exists
if not exist "cloudflared.exe" (
    echo.
    echo ERROR: cloudflared.exe not found in current folder!
    echo Please ensure cloudflared.exe is in this directory.
    pause
    exit /b 1
)

echo [1/2] Starting FastAPI backend server...
echo.

:: Start the FastAPI server in background
start "URD_Backend" .\.venv\Scripts\python.exe launch_desk.py

:: Wait a moment for server to start
timeout /t 3 /nobreak > nul

echo.
echo [2/2] Generating public tunnel with Cloudflare...
echo.

:: Run cloudflared in its own window so the public URL stays visible
echo Opening Cloudflare tunnel window...
start "URD_Tunnel" cmd /k cloudflared tunnel --url http://127.0.0.1:8000

echo.
echo ============================================
echo Public URL Generated!
echo ============================================
echo.
echo Look at the "URD_Tunnel" window - your public
echo access link is the https://...trycloudflare.com URL.
echo.
echo ============================================
echo Instructions:
echo 1. Copy that URL and share it with reviewers
echo 2. They can access your API at: URL/docs
echo 3. API endpoints: /api/predict, /api/scenarios, /api/priority
echo.
echo To stop: close the URD_Tunnel and URD_Backend windows.
echo.
pause