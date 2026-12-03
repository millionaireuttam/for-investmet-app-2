@echo off
title For Timepass - http://localhost:3000
cd /d "%~dp0for-timepass"

rem Build once if there is no production build yet
if not exist ".next\BUILD_ID" (
  echo Building For Timepass for the first time, please wait...
  call npm run build
)

rem Open the browser after a short delay, then start the server
start "" /min cmd /c "timeout /t 4 >nul & start http://localhost:3000"
echo.
echo  For Timepass is running at http://localhost:3000
echo  Keep this window open. Close it to stop the app.
echo.
call npx next start -p 3000
