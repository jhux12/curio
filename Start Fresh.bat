@echo off
title Start Curio fresh
cd /d "%~dp0"
echo.
if not exist mind (
  echo  Curio is already fresh: there are no memories yet.
  echo.
  pause
  exit /b 0
)
echo  This gives Curio a brand-new mind: no memories, no name, no feelings yet.
echo  The old mind is not deleted. It is moved into the "old minds" folder.
echo  Close Curio first ^(its black window^) if it is running.
echo.
choice /c YN /m "  Start Curio fresh"
if errorlevel 2 exit /b 0
if not exist "old minds" mkdir "old minds"
set "STAMP=%date:~-4%-%date:~4,2%-%date:~7,2% %time:~0,2%%time:~3,2%"
set "STAMP=%STAMP: =0%"
move "mind" "old minds\mind %STAMP%" >nul
if errorlevel 1 (
  echo.
  echo  Could not move the mind folder. Curio is probably still running:
  echo  close its black window, then try again.
  echo.
  pause
  exit /b 1
)
echo.
echo  Done. Double-click "Start Curio Room.bat" to meet the new Curio.
echo.
pause
