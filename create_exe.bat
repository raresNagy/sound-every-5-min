@echo off
echo ========================================
echo Creating Standalone Executable
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed!
    pause
    exit /b 1
)

echo Installing PyInstaller...
python -m pip install pyinstaller

if errorlevel 1 (
    echo ERROR: Failed to install PyInstaller
    pause
    exit /b 1
)

echo.
echo Building executable...
pyinstaller --onefile --noconsole --name "AudioPlayer" audio_player.py

if errorlevel 1 (
    echo ERROR: Failed to build executable
    pause
    exit /b 1
)

echo.
echo ========================================
echo Build Complete!
echo ========================================
echo.
echo Your portable executable is located at:
echo   dist\AudioPlayer.exe
echo.
echo IMPORTANT: Copy your MP3 file to the same folder as AudioPlayer.exe
echo Or edit audio_player.py to use a different path before building.
echo.
pause
