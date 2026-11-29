@echo off
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
  echo Python was not found. Install Python 3.11 or newer from python.org ^(tick "Add python.exe to PATH"^), then run this again.
  pause
  exit /b 1
)
rem Install packages only the first time (or when something is missing), so later launches are fast.
python -c "import PySide6, numpy, PIL, psutil, proctap, winrt.windows.media.control" >nul 2>nul
if errorlevel 1 (
  echo First run: installing the packages AURORA needs. This takes a minute...
  python -m pip install -r requirements-windows.txt
  python -c "import PySide6, numpy, PIL, psutil, proctap, winrt.windows.media.control" >nul 2>nul
  if errorlevel 1 (
    echo.
    echo Install failed - see the messages above. Send me a screenshot of this window.
    pause
    exit /b 1
  )
)
python -m aurora.windows.app %*
if errorlevel 1 (
  echo.
  echo AURORA stopped with an error - see the messages above.
  pause
)
