@echo off
setlocal

set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

echo === Running make_pico.bat...
call "%ROOT%\make_pico.bat"
if errorlevel 1 (
    echo === ERROR: make_pico.bat failed.
    exit /b 1
)

echo === Running upload.bat...
call "%ROOT%\upload.bat"
if errorlevel 1 (
    echo === ERROR: upload.bat failed.
    exit /b 1
)

echo === Running terminal.bat...
call "%ROOT%\terminal.bat"
if errorlevel 1 (
    echo === ERROR: terminal.bat failed.
    exit /b 1
)

echo === All scripts completed successfully.
endlocal
exit /b 0
