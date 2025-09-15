# Quick Setup Guide

## For Students Following the Tutorial

### 1. Clone This Repository
```bash
git clone <your-repo-url>
cd wasm-calculator
```

### 2. Install Emscripten SDK

**Windows:**
```cmd
git clone https://github.com/emscripten-core/emsdk.git
cd emsdk
emsdk install latest
emsdk activate latest
emsdk_env.bat
```

**Mac/Linux:**
```bash
git clone https://github.com/emscripten-core/emsdk.git
cd emsdk
./emsdk install latest
./emsdk activate latest
source ./emsdk_env.sh
```

### 3. Build the Project

**Windows:**
```cmd
build.bat
```

**Mac/Linux:**
```bash
chmod +x build.sh
./build.sh
```

### 4. Run the Application

```bash
cd www
python -m http.server 8000
# Open http://localhost:8000 in your browser
```

## Alternative: Using Node.js

If you prefer Node.js:

```bash
npm install
npm run build
npm run serve-node
```

## What You'll See

- A functional calculator with basic arithmetic operations
- Memory management features
- Real-time result display
- Error handling for division by zero

## Files Generated

After building, you'll have:
- `www/calculator.js` - JavaScript wrapper
- `www/calculator.wasm` - WebAssembly binary
- `www/index.html` - Web interface

## Need Help?

Check the [TUTORIAL.md](TUTORIAL.md) for detailed explanations of each step and the underlying concepts.
