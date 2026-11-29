@echo off
cd /d "%~dp0"
python -m pip install -q -r requirements-windows.txt
if errorlevel 1 (
  echo.
  echo Install failed - see the message above.
  pause
  exit /b 1
)
python -m aurora.windows.audio_probe %*
echo.
pause
