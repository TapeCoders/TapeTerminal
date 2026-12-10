@echo off
setlocal EnableExtensions EnableDelayedExpansion
color 0a
:: ============================================================================
:: Command:     proc.cmd
:: Module:      TapeTerminal Core Utilities (Release 1.2.000)
:: Description: View, filter, and terminate active system processes
:: ============================================================================

if "%~1"=="" goto :ListTop
if /I "%~1"=="/?" goto :Help
if /I "%~1"=="-h" goto :Help
if /I "%~1"=="--help" goto :Help
if /I "%~1"=="-l" goto :ListAll
if /I "%~1"=="-f" goto :FindProc
if /I "%~1"=="-k" goto :KillProc

echo [ERROR] Unknown flag: "%~1". Type "proc /?" for usage.
endlocal & exit /b 1

:ListTop
echo.
echo [TapeTerminal Process Monitor - Top Memory Consumers]
echo -------------------------------------------------------------------------
powershell -NoProfile -Command "Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 12 Name, Id, @{Name='Memory(MB)';Expression={[math]::Round($_.WorkingSet64 / 1MB, 1)}} | Format-Table -AutoSize"
endlocal & exit /b 0

:ListAll
echo.
echo [Active System Processes]
echo -------------------------------------------------------------------------
tasklist /FO TABLE /NH | sort
endlocal & exit /b 0

:FindProc
if "%~2"=="" (
    echo [ERROR] Missing search term. Example: proc -f chrome
    endlocal & exit /b 1
)
echo.
echo [Searching Processes Matching: "%~2"]
echo -------------------------------------------------------------------------
tasklist /FI "IMAGENAME eq *%~2*" 2>nul | findstr /I "%~2"
if %errorlevel% neq 0 (
    echo No active processes found matching "%~2".
)
echo.
endlocal & exit /b 0

:KillProc
if "%~2"=="" (
    echo [ERROR] Missing target PID or Image Name. Example: proc -k notepad.exe
    endlocal & exit /b 1
)
echo %~2| findstr /R "^[0-9][0-9]*$" >nul
if %errorlevel% equ 0 (
    taskkill /PID %~2 /F
) else (
    taskkill /IM "%~2" /F
)
endlocal & exit /b %errorlevel%

:Help
echo.
echo Usage: proc [option] [target]
echo.
echo Options:
echo   (none)        Show top 12 processes by RAM usage
echo   -l            List all running processes alphabetically
echo   -f ^<name^>     Filter processes by name (e.g., proc -f cmd)
echo   -k ^<target^>   Force-kill a process by PID or name (e.g., proc -k 1234)
echo   /?, -h        Display this help menu
echo.
endlocal & exit /b 0
