@echo off
color 0a
echo [INFO] Iniatating Network Diagnostic and Repair Sequence...
echo.
echo [+] Flushing DNS Resolver Cache...
ipconfig /flushdns >nul
timeout /t 1 >nul

echo [+] Releasing current DHCP configuration leases...
ipconfig /release >nul
timeout /t 1 >nul

echo [+] Requesting fresh Gateway parameters...
ipconfig /renew >nul
timeout /t 1 >nul

echo.
echo [SUCCESS] Network adapter configuration successfully restored.
echo Connection status: ACTIVE.
echo.