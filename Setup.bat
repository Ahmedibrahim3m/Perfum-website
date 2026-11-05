@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title NOIRE - First Time Setup

echo ================================================
echo            NOIRE - FIRST TIME SETUP
echo ================================================
echo.
where node >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Node.js is not installed or is not on PATH.
  echo Install Node.js 20 or newer from https://nodejs.org/
  goto :failed
)
where npm >nul 2>&1
if errorlevel 1 (
  echo [ERROR] npm is not available.
  goto :failed
)
for /f "tokens=1 delims=.v" %%V in ('node -v') do set "NODE_MAJOR=%%V"
if not defined NODE_MAJOR goto :version_error
if %NODE_MAJOR% LSS 20 goto :version_error

echo [1/3] Preparing environment configuration...
if not exist ".env" (
  if not exist ".env.example" (
    echo [ERROR] .env.example file is missing.
    goto :failed
  )
  copy /y ".env.example" ".env" >nul
  echo Created .env from .env.example
) else (
  echo Existing .env preserved.
)
echo.
echo [2/3] Installing dependencies...
call npm install
if errorlevel 1 goto :failed
echo.
echo [3/3] Creating local database and sample products...
call npm run setup
if errorlevel 1 goto :failed
echo.
echo ================================================
echo Setup complete!
echo Local demo login: admin / password configured in .env
echo You MUST change the demo admin password before hosting.
echo Double-click Start.bat to launch the website.
echo Before taking real orders, edit .env to set
echo your WhatsApp number and payment details.
echo ================================================
pause
exit /b 0

:version_error
echo [ERROR] Node.js 20 or newer is required.
goto :failed
:failed
echo.
echo Setup did not finish. Fix the error above and retry.
pause
exit /b 1
