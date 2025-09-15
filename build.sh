#!/bin/bash

echo "Building WebAssembly Calculator..."

# Check if emcc is available
if ! command -v emcc &> /dev/null; then
    echo "Error: emcc not found. Please ensure Emscripten SDK is installed and activated."
    echo "Run: source emsdk_env.sh"
    exit 1
fi

# Create www directory if it doesn't exist
mkdir -p www

# Compile C++ to WebAssembly
echo "Compiling calculator.cpp to WebAssembly..."
emcc src/calculator.cpp -o www/calculator.js --bind -s WASM=1 -s EXPORT_ES6=1 -s MODULARIZE=1 -s EXPORT_NAME="Calculator" -s ALLOW_MEMORY_GROWTH=1

if [ $? -eq 0 ]; then
    echo "Build successful! Generated files:"
    echo "- www/calculator.js"
    echo "- www/calculator.wasm"
    echo ""
    echo "To test the application, start a web server in the www directory:"
    echo "  cd www"
    echo "  python -m http.server 8000"
    echo "  Then open http://localhost:8000 in your browser"
else
    echo "Build failed! Check the error messages above."
    exit 1
fi
