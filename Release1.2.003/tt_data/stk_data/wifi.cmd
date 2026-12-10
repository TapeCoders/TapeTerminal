@echo off
echo [INFO] Querying Windows WLAN Security Vault...
echo.

:: Automatically pull active network profile and extract security key
for /f "tokens=2 delims=:" %%a in ('netsh wlan show interfaces ^| findstr /c:" SSID"') do set "CURRENT_SSID=%%a"
set "CURRENT_SSID=%CURRENT_SSID:~1%"

if "%CURRENT_SSID%"=="" (
    echo [ERROR] No active wireless interface detected.
) else (
    echo ACTIVE NETWORK: %CURRENT_SSID%
    echo --------------------------------------------------
    netsh wlan show profile name="%CURRENT_SSID%" key=clear | findstr /c:"Key Content"
    echo --------------------------------------------------
)
echo.
pause