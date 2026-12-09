@echo off
title getinfo
echo Zipping Info...
timeout /t 10 >nul
cls
echo Outputting info in text...
timeout /t 5 >nul
cd C:\
timeout /t 1 >nul
:loop
color 0a
color 2
dir/s
goto loop