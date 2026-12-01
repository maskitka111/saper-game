@echo off
chcp 65001 >nul
title Обновить сайт
cd /d "%~dp0"
set "GIT=C:\Program Files\Git\cmd\git.exe"
if not exist "%GIT%" set "GIT=git"

"%GIT%" add -A
"%GIT%" -c user.name="maskitka111" -c user.email="maskitka111@users.noreply.github.com" commit -m "update %date% %time%"
"%GIT%" push
echo.
echo Готово. Через ~1 минуту изменения появятся на https://maskitka111.github.io/saper-game/
pause
