@echo off
rem ---- Mission Control launcher (normal browser window) ----
cd /d "%~dp0"
set PY=python
where py >nul 2>nul && set PY=py
echo Checking Python. The first time, this can take a few minutes.
%PY% -c "print('Python is ready.')" || (
  echo.
  echo Python is not installed yet. It is free here:
  echo   https://www.python.org/downloads/windows/
  echo Install it, then double-click this file again.
  pause
  exit /b 1
)
%PY% -c "import psutil" 2>nul || (
  echo Installing psutil ^(one-time^)...
  %PY% -m pip install psutil
)
start "Mission Control Server" /min %PY% server.py
timeout /t 2 /nobreak >nul
start "" "http://localhost:8360"
