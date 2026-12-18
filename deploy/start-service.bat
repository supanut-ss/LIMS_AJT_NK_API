@echo off
net session >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Please run this script as Administrator.
    pause
    exit /b 1
)
sc.exe start LimsAjtNkOcrWorker
sc.exe query LimsAjtNkOcrWorker
pause
