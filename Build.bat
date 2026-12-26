@echo off
setlocal
cd /d "%~dp0"
title Triforge Large HUD - Build
set "PROJECT=src\TriforgeLargeHUD\TriforgeLargeHUD.csproj"
echo === Triforge Large HUD - Release build ===
where dotnet >nul 2>&1
if errorlevel 1 goto missing
dotnet --version
if errorlevel 1 goto missing
set "SDK_OK="
for /f "tokens=1 delims=." %%V in ('dotnet --version 2^>nul') do if %%V GEQ 9 set "SDK_OK=1"
if not defined SDK_OK goto missing
if not exist "%PROJECT%" goto failed
dotnet publish "%PROJECT%" -c Release -p:PublishProfile=Triforge
if errorlevel 1 goto failed
echo.
echo Build and publish completed.
echo Packages: "%~dp0src\TriforgeLargeHUD\.triforge\Packages"
pause
exit /b 0
:missing
echo ERROR: Install the .NET 9 SDK or newer before building.
pause
exit /b 1
:failed
echo.
echo ERROR: Build or packaging failed. See the output above.
pause
exit /b 1
