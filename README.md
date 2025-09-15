<<<<<<< HEAD
# WebAssembly Calculator Tutorial

A comprehensive tutorial demonstrating how to create a calculator application using C++ and WebAssembly (WASM). This project serves as a practical introduction to WebAssembly development for 2nd-year computer science students.

## Overview

This tutorial covers the complete process of:
- Setting up the Emscripten SDK for WebAssembly compilation
- Writing C++ code with JavaScript bindings
- Compiling C++ to WebAssembly
- Creating an interactive web interface
- Deploying and testing the application

## Project Structure

```
wasm-calculator/
├── src/
│   └── calculator.cpp          # C++ source code with Emscripten bindings
├── www/
│   ├── index.html             # Web interface
│   ├── calculator.js          # Generated JavaScript wrapper (build output)
│   └── calculator.wasm        # Generated WebAssembly binary (build output)
├── build.bat                  # Windows build script
├── build.sh                   # Unix/Linux build script
└── README.md                  # This file
```

## Prerequisites

- **Emscripten SDK**: Required for compiling C++ to WebAssembly
- **Web Browser**: Modern browser with WebAssembly support
- **Local Web Server**: For testing (Python, Node.js, or any HTTP server)

## Quick Start

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd wasm-calculator
```

### 2. Install Emscripten SDK
Follow the official Emscripten installation guide: https://emscripten.org/docs/getting_started/downloads.html

### 3. Build the Project

**Windows:**
```cmd
build.bat
```

**Unix/Linux/Mac:**
```bash
chmod +x build.sh
./build.sh
```

**Manual Build:**
```bash
emcc src/calculator.cpp -o www/calculator.js --bind -s WASM=1 -s EXPORT_ES6=1 -s MODULARIZE=1 -s EXPORT_NAME="Calculator" -s ALLOW_MEMORY_GROWTH=1
```

### 4. Run the Application
Start a local web server in the `www` directory:

**Using Python:**
```bash
cd www
python -m http.server 8000
```

**Using Node.js:**
```bash
cd www
npx serve
```

Then open your browser and navigate to `http://localhost:8000`

## Features

The calculator application demonstrates:

- **Basic Arithmetic Operations**: Addition, subtraction, multiplication, division
- **Advanced Functions**: Power operations and factorial calculations
- **Memory Management**: Store and retrieve previous results
- **Error Handling**: Division by zero protection
- **WebAssembly Integration**: Seamless C++ to JavaScript communication

## Technical Details

### C++ Implementation
The calculator is implemented as a C++ class with the following features:
- Object-oriented design with private memory storage
- Input validation and error handling
- Console logging for debugging
- Emscripten bindings for JavaScript integration

### WebAssembly Compilation
The C++ code is compiled using Emscripten with the following flags:
- `--bind`: Enables Embind for automatic JavaScript bindings
- `-s WASM=1`: Generates WebAssembly output
- `-s EXPORT_ES6=1`: Uses ES6 module syntax
- `-s MODULARIZE=1`: Creates a modular output
- `-s EXPORT_NAME="Calculator"`: Sets the module name
- `-s ALLOW_MEMORY_GROWTH=1`: Allows dynamic memory growth

### Web Interface
The HTML interface provides:
- Clean, responsive design
- Real-time calculation display
- Memory management controls
- Error state handling

## Learning Objectives

After completing this tutorial, students will understand:

1. **WebAssembly Fundamentals**: What WASM is and how it works
2. **Emscripten Toolchain**: How to set up and use the Emscripten SDK
3. **C++ to WASM Compilation**: The process of converting C++ to WebAssembly
4. **JavaScript Integration**: How to call WASM functions from JavaScript
5. **Web Development**: Creating interactive web applications with WASM

## Troubleshooting

### Common Issues

1. **Emscripten not found**: Ensure the Emscripten SDK is properly installed and activated
2. **CORS errors**: Always serve files through a web server, not by opening HTML directly
3. **Module loading errors**: Check that all generated files are in the correct directory

### Browser Compatibility
- Chrome 57+
- Firefox 52+
- Safari 11+
- Edge 16+

## Further Reading

- [WebAssembly Official Documentation](https://webassembly.org/)
- [Emscripten Documentation](https://emscripten.org/docs/)
- [WebAssembly Specification](https://webassembly.github.io/spec/)

## License

This project is created for educational purposes as part of the IMY 320 course. Feel free to use and modify for learning purposes.

## Author

Created as part of the IMY 320 Written Research assignment, demonstrating practical WebAssembly development skills.
=======
# IMY320-WASM
>>>>>>> 64e1ad8c2a37891731882497d48acff397660e83
