@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title NOIRE - Development Server

echo ================================================
echo              NOIRE - START
 echo ================================================
echo.
if not exist "node_modules" (
  echo [ERROR] Dependencies missing. Run Setup.bat first.
  goto :failed
)
if not exist ".env" (
  echo [ERROR] .env missing. Run Setup.bat first.
  goto :failed
)
where npm >nul 2>&1
if errorlevel 1 (
  echo [ERROR] npm not found. Install Node.js 20 or newer.
  goto :failed
)
echo Starting website at http://localhost:3000
echo If port 3000 is already in use, close the other app first.
echo Browser will open when the server is ready.
echo Keep this window open while using the website.
echo Press Ctrl+C to stop the server.
echo.
start "" /min powershell -NoProfile -ExecutionPolicy Bypass -Command "$u='http://localhost:3000'; for($i=0;$i -lt 90;$i++){try{$r=Invoke-WebRequest -Uri $u -UseBasicParsing -TimeoutSec 2; if($r.StatusCode -ge 200 -and $r.StatusCode -lt 500){Start-Process $u;break}}catch{};Start-Sleep -Seconds 2}"
call npm run dev -- -p 3000
if errorlevel 1 goto :failed
echo.
echo Website stopped.
pause
exit /b 0
:failed
echo.
echo Failed to start. Check the error above.
pause
exit /b 1
