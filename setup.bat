@echo off
title Curio setup
cd /d "%~dp0"
echo.
echo  === Curio setup ===
echo.

rem ---- find Python: the py launcher first, then python ----
set "PY="
py -3 --version >nul 2>nul
if not errorlevel 1 set "PY=py -3"
if not defined PY (
  python --version >nul 2>nul
  if not errorlevel 1 set "PY=python"
)
if not defined PY goto nopython

ollama --version >nul 2>nul
if errorlevel 1 goto noollama

echo  [1/3] Installing the Python libraries Curio needs, voice included...
%PY% -m pip install --quiet --upgrade requests edge-tts pygame
if errorlevel 1 (
  echo  Could not install the Python libraries. Check your internet connection and try again.
  pause
  exit /b 1
)

echo.
echo  [2/3] Getting Curio's memory model ^(about 270 MB, first time only^)...
ollama pull nomic-embed-text
if errorlevel 1 (
  echo  Could not download the memory model. Is the Ollama app open? ^(Look for the llama icon by the clock.^)
  pause
  exit /b 1
)

echo.
echo  [3/3] Backup brain
echo  Curio thinks and talks with Claude over the internet. A small backup brain on this PC
echo  keeps it going if the internet drops or the daily budget runs out.
choice /c YN /t 20 /d N /m "  Download the backup brain now (about 2 GB)"
if errorlevel 2 goto done
ollama pull qwen2.5:3b

:done
echo.
echo  All set. Starting Curio's room...
start "" "%~dp0Start Curio Room.bat"
timeout /t 3 >nul
exit /b 0

:nopython
echo  Python isn't installed yet. It's free, and Curio needs it to run.
echo.
choice /c YN /m "  Install Python now using Windows' built-in installer"
if errorlevel 2 goto manualpython
winget install -e --id Python.Python.3.12 --scope user --accept-source-agreements --accept-package-agreements
if errorlevel 1 goto manualpython
echo.
echo  Python is installed. Close this window, then double-click setup.bat again.
echo.
pause
exit /b 0

:manualpython
echo  To install it yourself:
echo  1. Go to https://www.python.org/downloads/ and download Python.
echo  2. On the first installer screen, tick "Add python.exe to PATH".
echo  3. Then double-click setup.bat again.
echo.
pause
exit /b 1

:noollama
echo  Ollama isn't installed yet. Curio uses it for its memory. It's free.
echo.
choice /c YN /m "  Install Ollama now using Windows' built-in installer"
if errorlevel 2 goto manualollama
winget install -e --id Ollama.Ollama --accept-source-agreements --accept-package-agreements
if errorlevel 1 goto manualollama
echo.
echo  Ollama is installed. Open it once from the Start menu, then double-click setup.bat again.
echo.
pause
exit /b 0

:manualollama
echo  Download Ollama from https://ollama.com/download, install it, open it once,
echo  then double-click setup.bat again.
echo.
pause
exit /b 1
