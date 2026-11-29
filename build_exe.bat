@echo off
rem Builds a Windows program (dist\AURORA\AURORA.exe) so you can run AURORA without Python or a console window.
rem Run this ON WINDOWS, after the packages are installed (run_aurora.bat does that the first time).
cd /d "%~dp0"
python -m pip install pyinstaller
if errorlevel 1 goto fail
python -m PyInstaller --noconfirm --clean --windowed --name AURORA ^
  --icon aurora\assets\icon.ico ^
  --add-data "aurora\assets;aurora\assets" ^
  --collect-submodules winrt --collect-submodules proctap ^
  --hidden-import PIL --hidden-import psutil ^
  start_aurora.pyw
if errorlevel 1 goto fail
echo.
echo Done:  dist\AURORA\AURORA.exe
echo Optional: open installer.iss with Inno Setup to make a Setup.exe installer.
pause
exit /b 0
:fail
echo.
echo The build failed - see the messages above. Send me a screenshot of this window.
pause
exit /b 1
