@echo off
setlocal

set "PROJECT_NAME=rp_ucosmos"
echo === Project name: %PROJECT_NAME%

rem Run from any directory; build output is written to .\build.
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"
set "BUILD_DIR=%ROOT%\build"
set "PICO_HOME=%USERPROFILE%\.pico-sdk"
set "PICO_SDK_VERSION=2.3.1"
set "PICO_TOOLCHAIN=RISCV_PICO_2_3_1_0"
set "PICO_CMAKE_VERSION=v4.3.4"
set "PICO_NINJA_VERSION=v1.13.2"

if not defined CMAKE_EXE set "CMAKE_EXE=%PICO_HOME%\cmake\%PICO_CMAKE_VERSION%\bin\cmake.exe"
if not defined NINJA_EXE set "NINJA_EXE=%PICO_HOME%\ninja\%PICO_NINJA_VERSION%\ninja.exe"
if not defined PICO_SDK_PATH set "PICO_SDK_PATH=%PICO_HOME%\sdk\%PICO_SDK_VERSION%"
if not defined PICO_TOOLCHAIN_PATH set "PICO_TOOLCHAIN_PATH=%PICO_HOME%\toolchain\%PICO_TOOLCHAIN%"

if not exist "%CMAKE_EXE%" (
    echo === CMake not found: "%CMAKE_EXE%"
    echo === Set CMAKE_EXE variable to the path of cmake.exe or change PICO_CMAKE_VERSION.
    exit /b 1
)

if not exist "%NINJA_EXE%" (
    echo === Ninja not found: "%NINJA_EXE%"
    echo === Set NINJA_EXE variable to the path of ninja.exe or change PICO_NINJA_VERSION.
    exit /b 1
)

if not exist "%PICO_SDK_PATH%" (
    echo === Pico SDK not found: "%PICO_SDK_PATH%"
    echo === Set PICO_SDK_PATH or PICO_SDK_VERSION.
    exit /b 1
)

if not exist "%PICO_TOOLCHAIN_PATH%" (
    echo === Toolchain not found: "%PICO_TOOLCHAIN_PATH%"
    echo === Set PICO_TOOLCHAIN_PATH or PICO_TOOLCHAIN.
    exit /b 1
)

echo === Configuration CMake ^(Ninja, Release^)
"%CMAKE_EXE%" -S "%ROOT%" -B "%BUILD_DIR%" -G Ninja "-DCMAKE_MAKE_PROGRAM=%NINJA_EXE%" -DCMAKE_BUILD_TYPE=Release
if errorlevel 1 (
    echo === CMake configuration failed.
    exit /b 1
)

echo === Building the entire project
"%NINJA_EXE%" -C "%BUILD_DIR%"
if errorlevel 1 (
    echo === Building failed.
    exit /b 1
)

if exist "%BUILD_DIR%\%PROJECT_NAME%.bin" (
    echo === Build successful: "%BUILD_DIR%\%PROJECT_NAME%.bin"
) else (
    echo === Build completed, but "%PROJECT_NAME%.bin" not found.
    exit /b 1
)

endlocal
exit /b 0
