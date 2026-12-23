@echo off
setlocal

set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

echo === Running make.bat...
call "%ROOT%\_make.bat"
if errorlevel 1 (
    echo === ERROR: make failed.
    exit /b 1
)

echo === Running upload.bat...
call "%ROOT%\_upload.bat"
if errorlevel 1 (
    echo === ERROR: upload failed.
    exit /b 1
)

echo === Running terminal.bat...
call "%ROOT%\_terminal.bat"
if errorlevel 1 (
    echo === ERROR: terminal failed.
    exit /b 1
)

echo === All scripts completed successfully.
endlocal
exit /b 0
