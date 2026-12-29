@echo off
setlocal

set "PROJECT_NAME=rp_ucosmos"

rem Run from any directory. Uploads build\<project name>.bin.
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

set "BUILD_DIR=%ROOT%\build"
set "PICO_HOME=%USERPROFILE%\.pico-sdk"
set "PICO_PICOTOOL_VERSION=2.3.1"
set "BIN_FILE=%BUILD_DIR%\%PROJECT_NAME%.bin"

if not defined PICOTOOL_EXE set "PICOTOOL_EXE=%PICO_HOME%\picotool\%PICO_PICOTOOL_VERSION%\picotool\picotool.exe"
if not defined PICO_UPLOAD_ADDRESS set "PICO_UPLOAD_ADDRESS=0x10000000"

if not exist "%PICOTOOL_EXE%" (
    echo === Not found: "%PICOTOOL_EXE%"
    echo === Set the PICOTOOL_EXE variable to the path of picotool.exe or change PICO_PICOTOOL_VERSION.
    exit /b 1
)

if not exist "%BIN_FILE%" (
    echo === File not found: "%BIN_FILE%".
    echo === Run make_pico.bat first.
    exit /b 1
)

echo === File: "%BIN_FILE%"
echo === Flash address: %PICO_UPLOAD_ADDRESS%
"%PICOTOOL_EXE%" load "%BIN_FILE%" -t bin -o %PICO_UPLOAD_ADDRESS% -v -f -x
if errorlevel 1 (
    echo === Upload failed.
    echo === Make sure the RP2040/RP2350 is connected and optionally enable BOOTSEL mode.
    exit /b 1
)

echo === Upload and verification completed successfully.
endlocal
exit /b 0
