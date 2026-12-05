@echo off
setlocal
cd /d "%~dp0"

where cmake >nul 2>nul
if errorlevel 1 (
    echo ERROR: CMake was not found. Install CMake and add it to PATH.
    exit /b 1
)

where ninja >nul 2>nul
if errorlevel 1 (
    echo ERROR: Ninja was not found. Install Ninja and add it to PATH.
    exit /b 1
)

where arm-none-eabi-gcc >nul 2>nul
if errorlevel 1 (
    echo ERROR: arm-none-eabi-gcc was not found. Install the Arm GNU Toolchain and add its bin folder to PATH.
    exit /b 1
)

echo Configuring CECHWN...
cmake --preset CECHWN
if errorlevel 1 goto build_failed

echo Building CECHWN...
cmake --build --preset CECHWN --parallel
if errorlevel 1 goto build_failed

if not exist "build\CECHWN\f4hwn.cechwn.bin" (
    echo ERROR: Build completed but the expected firmware image was not generated.
    exit /b 1
)

echo.
echo Build successful:
echo %~dp0build\CECHWN\f4hwn.cechwn.bin
exit /b 0

:build_failed
echo.
echo ERROR: CECHWN build failed. Review the error output above.
exit /b 1
