@echo off
setlocal
cd /d "%~dp0"
title Triforge Large HUD - Build
set "PROJECT=src\TriforgeLargeHUD\TriforgeLargeHUD.csproj"
echo === Triforge Large HUD - Release build ===
where dotnet >nul 2>&1
if errorlevel 1 goto missing
dotnet --list-sdks | findstr /b /c:"9." >nul
if errorlevel 1 goto missing
if not exist "%PROJECT%" goto failed
dotnet publish "%PROJECT%" -c Release -p:PublishProfile=Triforge
if errorlevel 1 goto failed
echo.
echo Build and publish completed.
echo Packages: "%~dp0src\TriforgeLargeHUD\.triforge\Packages"
pause
exit /b 0
:missing
echo ERROR: Install the .NET 9 SDK before building.
pause
exit /b 1
:failed
echo.
echo ERROR: Build or packaging failed. See the output above.
pause
exit /b 1
