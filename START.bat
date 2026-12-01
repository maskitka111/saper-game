@echo off
chcp 65001 >nul
title Сапёр — локальный сервер
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js не найден. Поставь его с https://nodejs.org/ и запусти снова.
  pause
  exit /b 1
)

start "" "http://localhost:8712/"
node "%~dp0server.js"
pause
