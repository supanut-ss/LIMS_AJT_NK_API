@echo off
setlocal

REM Removes the LIMS AJT NK OCR Worker Windows Service.
REM Files in the target folder are kept (config and logs are not deleted).

set SERVICE_NAME=LimsAjtNkOcrWorker

net session >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Please run this script as Administrator.
    pause
    exit /b 1
)

sc.exe query %SERVICE_NAME% >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Service %SERVICE_NAME% is not installed.
    pause
    exit /b 0
)

echo Stopping service...
sc.exe stop %SERVICE_NAME% >nul 2>&1
timeout /t 5 /nobreak >nul

echo Deleting service...
sc.exe delete %SERVICE_NAME%

echo.
echo Service removed. Files in C:\Services\LIMS-OCR-Worker were left in place.
pause
