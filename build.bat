@echo off
REM Production build for the React + Vite application.
cd /d "%~dp0"
where npm >nul 2>nul
if errorlevel 1 (
  echo Error: Node.js and npm are required. Install Node.js first.
  exit /b 1
)
echo Installing dependencies...
npm install
if errorlevel 1 exit /b 1
echo Building production files...
npm run build
if errorlevel 1 exit /b 1
echo.
echo Build completed. Production files are in: app\dist\
pause
