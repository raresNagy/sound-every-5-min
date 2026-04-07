@echo off
echo ========================================
echo Audio Player - One-Click Setup
echo ========================================
echo.
echo This will:
echo 1. Install Python dependencies
echo 2. Create a standalone executable
echo 3. Set everything up for you
echo.
pause

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: Python is not installed or not in PATH!
    echo.
    echo Please install Python from: https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during installation
    echo.
    echo After installing Python, run this script again.
    pause
    exit /b 1
)

echo.
echo [1/3] Installing dependencies...
python -m pip install --upgrade pip --quiet
python -m pip install -r requirements.txt --quiet
python -m pip install pyinstaller --quiet

if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo [2/3] Building standalone executable...
pyinstaller --onefile --noconsole --name "AudioPlayer" --icon=NONE audio_player.py

if errorlevel 1 (
    echo ERROR: Failed to build executable
    pause
    exit /b 1
)

echo [3/3] Cleaning up build files...
rmdir /s /q build 2>nul
del AudioPlayer.spec 2>nul

echo.
echo ========================================
echo SUCCESS! Setup Complete!
echo ========================================
echo.
echo Your portable application is ready at:
echo   dist\AudioPlayer.exe
echo.
echo NEXT STEPS:
echo 1. Place your MP3 file named "audio.mp3" in the dist folder
echo 2. Run dist\AudioPlayer.exe to test
echo 3. To run on startup: Win+R, type "shell:startup", 
echo    then create a shortcut to AudioPlayer.exe there
echo.
echo You can now delete everything except the "dist" folder
echo if you want to keep only the portable app.
echo.
pause
