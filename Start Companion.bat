@echo off
cd /d "%~dp0"
where pyw >nul 2>nul
if not errorlevel 1 (
  start "" pyw -3 companion.pyw
  exit /b 0
)
start "" pythonw companion.pyw
