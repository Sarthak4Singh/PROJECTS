@echo off
title Fullstack AI Resume Analyzer — Local Server
echo ============================================================
echo   Fullstack AI Resume Analyzer (MERN + Gemini AI + ATS)
echo   Starting Local Development Environment...
echo ============================================================
echo.

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed! Please install Node.js v22.23.5 LTS from https://nodejs.org/
    pause
    exit /b 1
)

if not exist "node_modules" (
    echo [1/2] Installing root, backend, and frontend dependencies ^(first-time setup^)...
    call npm run install:all
)

if not exist "server\.env" (
    copy "server\.env.example" "server\.env" >nul
)

echo.
echo [2/2] Launching Backend ^(http://localhost:5000^) and Frontend ^(http://localhost:5173^)...
echo       Opening http://localhost:5173 in your browser in 3 seconds...
start "" cmd /c "timeout /t 3 >nul && start http://localhost:5173"
call npm run dev
pause
