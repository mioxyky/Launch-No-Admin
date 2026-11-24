@echo off
title Launch No Admin
echo select .exe file...

:: Use PowerShell to open the native Windows file dialog
set "psCommand=Add-Type -AssemblyName System.Windows.Forms; $f = New-Object System.Windows.Forms.OpenFileDialog; $f.Title = 'Launch No Admin - Select a program'; $f.Filter = 'Programs (*.exe)|*.exe|All files (*.*)|*.*'; if ($f.ShowDialog() -eq 'OK') { $f.FileName }"

for /f "usebackq delims=" %%I in (`powershell -NoProfile -Command "%psCommand%"`) do set "SELECTED_FILE=%%I"

:: Exit cleanly if the user cancels
if "%SELECTED_FILE%"=="" (
    echo No file selected.
    timeout /t 1 /nobreak >nul
    exit /b
)

:: Apply compatibility layer and launch the selected file
echo Launching: "%SELECTED_FILE%"
set "__COMPAT_LAYER=RunAsInvoker"
start "" "%SELECTED_FILE%"

exit
