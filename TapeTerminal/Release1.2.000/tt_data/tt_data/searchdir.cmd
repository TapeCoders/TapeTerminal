@echo off
title searchdir
cls
color 0B

:: ==========================================
:: AUTOMATIC SELF-ELEVATION BLOCK
:: ==========================================
net session >nul 2>&1
if %errorLevel% == 0 (
    goto :admin_confirmed
) else (
    echo [!] Requesting Administrative privileges to scan all directories...
    goto :elevate
)

:elevate
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    echo UAC.ShellExecute "cmd.exe", "/c ""%~s0""", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /b

:admin_confirmed
:: ==========================================
:: MAIN SCRIPT START
:: ==========================================
:search_prompt
cls
echo ======================================================================
echo                             EVERYTHING SEARCH                     
echo ======================================================================
echo.
echo Type the name of the file or folder you want to find. 
echo You can use wildcards (e.g., *.txt to find all text files).
echo.
echo ======================================================================
echo.
set /p search_term="SEARCH BAR -> "

if "%search_term%"=="" (
    echo.
    echo [!] You didn't type anything. Please enter a search term.
    timeout /t 2 >nul
    goto search_prompt
)

cls
echo ======================================================================
echo  Searching all directories for: "%search_term%"
echo  Please wait... (This can take a few minutes depending on drive size)
echo ======================================================================
echo.

:: Loop through all possible drive letters from A to Z
for %%d in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist %%d:\ (
        echo [i] Scanning Drive %%d:...
        :: /s searches subdirectories, /b uses bare format, /a finds all files including hidden
        dir "%%d:\*%search_term%*" /s /b /a 2>nul
    )
)

echo.
echo ======================================================================
echo  Search Complete!
echo ======================================================================
echo.
echo [1] Search for something else
echo [2] Exit
echo.
set /p post_choice="What would you like to do? (1-2): "

if "%post_choice%"=="1" goto search_prompt
exit
