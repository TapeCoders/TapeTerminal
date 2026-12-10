@echo off
color 0a
echo [!]
timeout /t 1 >nul

:matrix_stream
color 0a
color 2
echo %RANDOM%%RANDOM% %RANDOM%%RANDOM% %RANDOM%%RANDOM% %RANDOM%%RANDOM% %RANDOM%%RANDOM% %RANDOM%%RANDOM%
goto matrix_stream
