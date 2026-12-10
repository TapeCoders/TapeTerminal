@echo off
setlocal EnableExtensions

echo TapeTerminal - V1.2.000
echo.
echo Purple = In standby/waiting
echo Green  = Active
echo Red    = Critical error
echo.
echo [Press Q to exit.]

:loop
color D
choice /C QN /N /T 1 /D N >nul
if errorlevel 1 if not errorlevel 2 goto :ExitClean

color 0a
choice /C QN /N /T 1 /D N >nul
if errorlevel 1 if not errorlevel 2 goto :ExitClean

color 4
choice /C QN /N /T 1 /D N >nul
if errorlevel 1 if not errorlevel 2 goto :ExitClean

goto :loop

:ExitClean
color D
echo.
echo [STANDBY] Returned to standby mode.
endlocal & exit /b 0
