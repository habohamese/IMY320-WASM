# WebAssembly Calculator

A simple calculator application demonstrating C++ to WebAssembly compilation using Emscripten.

## Features

- Basic arithmetic operations (add, subtract, multiply, divide)
- Power operations and factorial calculations
- Memory management
- Error handling for division by zero

## Quick Start

### Prerequisites
- Emscripten SDK installed and activated
- Modern web browser
- Local web server

### Build and Run

**Windows:**
```cmd
build.bat
cd www
python -m http.server 8000
```

**Unix/Linux/Mac:**
```bash
chmod +x build.sh
./build.sh
cd www
python -m http.server 8000
```

Open `http://localhost:8000` in your browser.

## Project Structure

```
wasm-calculator/
├── src/calculator.cpp     # C++ source code
├── www/index.html         # Web interface
├── build.bat             # Windows build script
└── build.sh              # Unix/Linux build script
```

## License

MIT License - Educational use only.
