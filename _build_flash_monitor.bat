@echo off
setlocal

set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

echo === BUILD
call "%ROOT%\_build.bat"
if errorlevel 1 (
    echo === ERROR: make failed.
    exit /b 1
)

echo === FLASH
call "%ROOT%\_flash.bat"
if errorlevel 1 (
    echo === ERROR: upload failed.
    exit /b 1
)

echo === MONITOR
call "%ROOT%\_monitor.bat"
if errorlevel 1 (
    echo === ERROR: terminal failed.
    exit /b 1
)

echo === All scripts completed successfully.
endlocal
exit /b 0
