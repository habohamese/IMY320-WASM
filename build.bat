@echo off
echo Building WebAssembly Calculator...

REM Check if emcc is available
where emcc >nul 2>nul
if %errorlevel% neq 0 (
    echo Error: emcc not found. Please ensure Emscripten SDK is installed and activated.
    echo Run: emsdk_env.bat
    pause
    exit /b 1
)

REM Create www directory if it doesn't exist
if not exist "www" mkdir www

REM Compile C++ to WebAssembly
echo Compiling calculator.cpp to WebAssembly...
emcc src/calculator.cpp -o www/calculator.js --bind -s WASM=1 -s EXPORT_ES6=1 -s MODULARIZE=1 -s EXPORT_NAME="Calculator" -s ALLOW_MEMORY_GROWTH=1

if %errorlevel% equ 0 (
    echo Build successful! Generated files:
    echo - www/calculator.js
    echo - www/calculator.wasm
    echo.
    echo To test the application, start a web server in the www directory:
    echo   cd www
    echo   python -m http.server 8000
    echo   Then open http://localhost:8000 in your browser
) else (
    echo Build failed! Check the error messages above.
)

pause
