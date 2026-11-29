@echo off
rem Puts an AURORA shortcut (with the logo) on your Desktop that starts it without a console window.
rem Use this if you run AURORA from the source folder (no .exe). Needs Python installed.
cd /d "%~dp0"
for /f "delims=" %%i in ('where pythonw 2^>nul') do set PYW=%%i & goto found
echo pythonw was not found. Install Python from python.org with "Add python.exe to PATH" ticked.
pause
exit /b 1
:found
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\AURORA.lnk'); $s.TargetPath='%PYW%'; $s.Arguments='\"%~dp0start_aurora.pyw\"'; $s.WorkingDirectory='%~dp0'; $s.IconLocation='%~dp0aurora\assets\icon.ico'; $s.Save()"
if errorlevel 1 (echo Could not create the shortcut. & pause & exit /b 1)
echo Shortcut created on your Desktop.
pause
