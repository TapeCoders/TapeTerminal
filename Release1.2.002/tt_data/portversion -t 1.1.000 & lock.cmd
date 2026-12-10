@echo off
timeout /t 7 >nul
color 7
title TapeTerminal
cls
echo {Version 1.1.000}
:: Give the file time to load, just in case.
timeout /t 4 >nul
echo Type "help" for a list of commands.
:: 1. Navigate to the desired folder directory
cd /d "tt_data"
:: 2. Create the input text prompt
set /p filename="%username%: TapeTerminal\tt_data>"

:: 3. Open the file with .cmd automatically appended
call "%filename%.cmd"
pause
cls
goto restart

:restart
color 7
echo {Version 1.1.000}
timeout /t 1 >nul
echo Type "help" for a list of commands.
:: 1 Create the input text prompt
set /p filename="%username%: TapeTerminal\tt_data>"

:: 2 Open the file with .cmd automatically appended
call "%filename%.cmd"
pause
cls
goto restart
