@echo off
echo Secure Terminal loading...
timeout /t 2 >nul
title STK Terminal
cls
color 7
timeout /t 1 >nul
echo Secure Terminal
timeout /t 2 >nul
:: 1. Navigate to the desired folder directory
cd /d "tt_data"
:: 2. Create the input text prompt
set /p filename="Type a command. > "

:: 3. Open the file using the variable
start "" "%filename%"
pause
cls
goto restart

:restart
echo Secure Terminal
:: 1 Create the input text prompt
set /p filename="Type a command. > "

:: 2 Open the file using the variable
start "" "%filename%"
pause
cls
goto restart