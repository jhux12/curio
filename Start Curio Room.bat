@echo off
cd /d "%~dp0"
title Curio's room
where py >nul 2>nul
if not errorlevel 1 (
  py -3 room_server.py
) else (
  python room_server.py
)
if errorlevel 1 pause
