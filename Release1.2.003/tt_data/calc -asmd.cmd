@echo off
setlocal EnableExtensions EnableDelayedExpansion

:: ============================================================================
:: Command:     calc -asmd
:: Module:      TapeTerminal Core Utilities (V1.2.002)
:: Description: Interactive Calculator with Reliable Remainder Display
:: ============================================================================

:CalcStart
:: Switch to Active state (Green)
color 0a
cls
echo ========================================================
echo           TapeTerminal Calculator (calc.cmd)
echo ========================================================
echo   [+] Add   [-] Subtract   [*] Multiply   [/] Divide
echo   Type Q at any prompt to exit back to TapeTerminal.
echo ========================================================
echo.

:: 1. Get First Number
set "NUM1="
set /p "NUM1=First number: "
if /I "%NUM1%"=="Q" goto :CleanExit
if "%NUM1%"=="" goto :InputError

:: Validate NUM1 is an integer
echo %NUM1%| findstr /R "^[-]*[0-9][0-9]*$" >nul
if %errorlevel% neq 0 goto :InputError

:: 2. Get Operator
set "OP="
set /p "OP=Operator (+, -, *, /): "
if /I "%OP%"=="Q" goto :CleanExit

:: 3. Get Second Number
set "NUM2="
set /p "NUM2=Second number: "
if /I "%NUM2%"=="Q" goto :CleanExit
if "%NUM2%"=="" goto :InputError

:: Validate NUM2 is an integer
echo %NUM2%| findstr /R "^[-]*[0-9][0-9]*$" >nul
if %errorlevel% neq 0 goto :InputError

:: 4. Route to Operation
echo.
echo --------------------------------------------------------
if "%OP%"=="+" goto :AddMath
if "%OP%"=="-" goto :SubMath
if "%OP%"=="*" goto :MulMath
if "%OP%"=="/" goto :DivMath

set "ERR_MSG=Invalid operator "%OP%". Use +, -, *, or /."
goto :MathError

:AddMath
set /a ANS=%NUM1% + %NUM2%
echo   %NUM1% + %NUM2% = %ANS%
goto :AskAgain

:SubMath
set /a ANS=%NUM1% - %NUM2%
echo   %NUM1% - %NUM2% = %ANS%
goto :AskAgain

:MulMath
set /a ANS=%NUM1% * %NUM2%
echo   %NUM1% * %NUM2% = %ANS%
goto :AskAgain

:DivMath
if %NUM2% equ 0 (
    set "ERR_MSG=Cannot divide by zero!"
    goto :MathError
)
set /a ANS=%NUM1% / %NUM2%
set /a REM=%NUM1% %% %NUM2%
if %REM% equ 0 (
    echo   %NUM1% / %NUM2% = %ANS%  ^(No remainder^)
) else (
    echo   %NUM1% / %NUM2% = %ANS% R%REM%  ^(Remainder: %REM%^)
)
goto :AskAgain

:InputError
set "ERR_MSG=Please enter whole numbers only!"

:MathError
:: Switch to Critical Error state (Red)
color 4
echo.
echo [CRITICAL ERROR] !ERR_MSG!
echo.
echo [Press C to try again, or Q to quit.]
choice /C CQ /N >nul
if errorlevel 2 goto :CleanExit
goto :CalcStart

:AskAgain
echo --------------------------------------------------------
echo.
echo [Press C for another calculation, or Q to quit.]
choice /C CQ /N >nul
if errorlevel 2 goto :CleanExit
goto :CalcStart

:CleanExit
echo.
echo Exiting Calculator...
endlocal & exit /b 0
