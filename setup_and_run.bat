@echo off
echo ========================================
echo  Drowsiness Detection - Setup and Run
echo ========================================

:: Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed.
    echo Please install Python from https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during install.
    pause
    exit /b
)

echo [1/3] Installing required libraries...
if exist "packages" (
    echo Found local packages folder - installing offline (fast)...
    pip install --no-index --find-links=packages -r requirements.txt
) else (
    echo No local packages found - downloading from internet (slow, dlib takes ~5 min)...
    pip install -r requirements.txt
)
if errorlevel 1 (
    echo ERROR: Failed to install libraries.
    pause
    exit /b
)

:: Download shape predictor model if missing
if not exist "shape_predictor_68_face_landmarks.dat" (
    echo [2/3] Downloading face landmark model (99MB)...
    powershell -Command "Invoke-WebRequest -Uri 'http://dlib.net/files/shape_predictor_68_face_landmarks.dat.bz2' -OutFile 'shape_predictor_68_face_landmarks.dat.bz2' -UseBasicParsing"
    echo Extracting model...
    python -c "import bz2; open('shape_predictor_68_face_landmarks.dat','wb').write(bz2.open('shape_predictor_68_face_landmarks.dat.bz2','rb').read())"
    del shape_predictor_68_face_landmarks.dat.bz2
) else (
    echo [2/3] Face landmark model already present.
)

echo [3/3] Starting detection...
echo NOTE: Edit detect22.py and change COM6 to your Arduino port if needed.
echo Press Q in the camera window to quit.
echo.
python detect22.py
pause
