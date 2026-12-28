@echo off
setlocal
cd /d "%~dp0"
if exist "Radio-Windows.zip" goto extract
copy /b Radio.zip.001+Radio.zip.002+Radio.zip.003+Radio.zip.004+Radio.zip.005+Radio.zip.006+Radio.zip.007 "Radio-Windows.zip"
if errorlevel 1 goto problem
:extract
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; if ((Get-FileHash -LiteralPath 'Radio-Windows.zip').Hash -ne '85e6ca7cf4ab2b137e80eabb7b72c7fe984c506ab66e19e0839d04d0ae3dd360') { throw 'Incomplete archive. Please extract the entire GitHub download into a fresh folder.' }; Expand-Archive -LiteralPath 'Radio-Windows.zip' -DestinationPath 'Game' -Force"
if errorlevel 1 goto problem
start "" explorer.exe "%CD%\Game"
exit /b 0
:problem
echo Please extract all seven parts together before running this file.
pause
exit /b 1
