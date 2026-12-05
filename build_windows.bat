@echo off
echo ============================================
echo   Building VitaAtlas for Windows (Release)
echo ============================================
flutter pub get
if %errorlevel% neq 0 exit /b %errorlevel%
flutter build windows --release
if %errorlevel% neq 0 exit /b %errorlevel%
echo.
echo Build complete! Find VitaAtlas at:
echo   build\windows\x64\runner\Release\vita_atlas.exe
pause
