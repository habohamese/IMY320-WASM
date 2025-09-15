# WebAssembly Calculator Tutorial

## Introduction to WebAssembly

WebAssembly (WASM) is a binary instruction format for a stack-based virtual machine. It's designed as a portable compilation target for programming languages, enabling deployment on the web for client and server applications. WebAssembly represents a significant advancement in web technology, allowing near-native performance for web applications.

### Why WebAssembly Matters

WebAssembly addresses several limitations of traditional web development:

1. **Performance**: Near-native execution speed, significantly faster than JavaScript for computationally intensive tasks
2. **Language Diversity**: Enables developers to use languages like C++, Rust, and C# for web development
3. **Code Reuse**: Allows existing codebases to be ported to the web without complete rewrites
4. **Security**: Sandboxed execution environment with controlled memory access

### WebAssembly in Computer Science Education

For 2nd-year computer science students, WebAssembly represents a bridge between:
- **Systems Programming**: Understanding low-level concepts like memory management and compilation
- **Web Development**: Modern web technologies and browser APIs
- **Software Engineering**: Cross-platform development and code optimization

This tutorial demonstrates practical applications of concepts learned in courses like:
- Data Structures and Algorithms
- Computer Organization
- Software Engineering
- Web Technologies

## Prerequisites

Before starting this tutorial, ensure you have:
- Basic knowledge of C++ programming
- Understanding of HTML, CSS, and JavaScript
- A modern web browser
- Command-line interface experience

## Step 1: Setting Up the Development Environment

### Installing Emscripten SDK

Emscripten is the primary toolchain for compiling C++ to WebAssembly. Follow these steps:

1. **Download Emscripten SDK**:
   ```bash
   git clone https://github.com/emscripten-core/emsdk.git
   cd emsdk
   ```

2. **Install and Activate**:
   ```bash
   ./emsdk install latest
   ./emsdk activate latest
   source ./emsdk_env.sh  # On Windows: emsdk_env.bat
   ```

3. **Verify Installation**:
   ```bash
   emcc --version
   ```

### Understanding Emscripten

Emscripten is a complete compiler toolchain that:
- Compiles C/C++ code to WebAssembly
- Generates JavaScript glue code for browser integration
- Provides bindings for browser APIs
- Handles memory management and garbage collection

## Step 2: Creating the Calculator Application

### Project Structure

Create the following directory structure:
```
wasm-calculator/
├── src/
│   └── calculator.cpp
├── www/
│   └── index.html
└── build scripts
```

### C++ Implementation

The calculator is implemented as a C++ class with the following design decisions:

#### Class Design
```cpp
class Calculator {
private:
    double memory;  // Stores the last calculation result
    
public:
    Calculator() : memory(0.0) {
        std::cout << "Calculator initialised!" << std::endl;
    }
    // ... methods
};
```

**Why this design?**
- **Encapsulation**: Private memory prevents external modification
- **State Management**: Maintains calculation history
- **Object-Oriented**: Demonstrates C++ OOP principles

#### Method Implementation

Each arithmetic operation follows a consistent pattern:
```cpp
double add(double a, double b) {
    double result = a + b;
    memory = result;  // Store result in memory
    std::cout << "Added " << a << " + " << b << " = " << result << std::endl;
    return result;
}
```

**Key aspects:**
- **Input Validation**: Handled in the web interface
- **Error Handling**: Division by zero returns NaN
- **Logging**: Console output for debugging
- **Memory Management**: Automatic storage of results

#### Emscripten Bindings

The crucial part is exposing C++ functions to JavaScript:

```cpp
EMSCRIPTEN_BINDINGS(calculator_module) {
    emscripten::class_<Calculator>("Calculator")
        .constructor<>()
        .function("add", &Calculator::add)
        .function("subtract", &Calculator::subtract)
        .function("multiply", &Calculator::multiply)
        .function("divide", &Calculator::divide)
        .function("power", &Calculator::power)
        .function("getMemory", &Calculator::getMemory)
        .function("clearMemory", &Calculator::clearMemory);
    
    emscripten::function("factorial", &factorial);
}
```

**Why Embind?**
- **Automatic Type Conversion**: Handles C++/JavaScript type mapping
- **Memory Management**: Automatic object lifecycle management
- **Error Handling**: Converts C++ exceptions to JavaScript errors
- **Performance**: Minimal overhead for function calls

## Step 3: Compilation Process

### Understanding the Compilation Command

```bash
emcc src/calculator.cpp -o www/calculator.js --bind -s WASM=1 -s EXPORT_ES6=1 -s MODULARIZE=1 -s EXPORT_NAME="Calculator" -s ALLOW_MEMORY_GROWTH=1
```

Let's break down each flag:

- `--bind`: Enables Embind for automatic JavaScript bindings
- `-s WASM=1`: Generates WebAssembly output (default is asm.js)
- `-s EXPORT_ES6=1`: Uses ES6 module syntax for modern JavaScript
- `-s MODULARIZE=1`: Creates a factory function instead of global variables
- `-s EXPORT_NAME="Calculator"`: Sets the module name
- `-s ALLOW_MEMORY_GROWTH=1`: Allows dynamic memory allocation

### Compilation Output

The compilation process generates two main files:

1. **calculator.wasm**: The WebAssembly binary containing compiled C++ code
2. **calculator.js**: JavaScript glue code that:
   - Loads the WASM module
   - Provides the JavaScript API
   - Handles memory management
   - Manages the module lifecycle

## Step 4: Web Interface Development

### HTML Structure

The web interface provides a clean, functional calculator:

```html
<div class="calculator">
    <h2>WASM Calculator</h2>
    <div>
        <input type="number" id="num1" placeholder="Number 1" value="10">
        <input type="number" id="num2" placeholder="Number 2" value="5">
    </div>
    <!-- Operation buttons -->
    <div class="result">Result: <span id="result">0</span></div>
    <div class="memory">Memory: <span id="memory">0</span></div>
</div>
```

### JavaScript Integration

The JavaScript code demonstrates modern ES6 module usage:

```javascript
import Calculator from './calculator.js';

let calculator;
let calculatorInstance;

async function init() {
    calculator = await Calculator();
    calculatorInstance = new calculator.Calculator();
    updateMemoryDisplay();
}
```

**Key concepts:**
- **Asynchronous Loading**: WASM modules load asynchronously
- **Module System**: ES6 imports for clean code organization
- **Error Handling**: Try-catch blocks for robust error management

### Function Mapping

Each calculator operation is mapped to a JavaScript function:

```javascript
window.calculate = function(operation) {
    const num1 = parseFloat(document.getElementById('num1').value) || 0;
    const num2 = parseFloat(document.getElementById('num2').value) || 0;
    
    let result;
    switch(operation) {
        case 'add': result = calculatorInstance.add(num1, num2); break;
        case 'subtract': result = calculatorInstance.subtract(num1, num2); break;
        // ... other operations
    }
    
    document.getElementById('result').textContent = isNaN(result) ? 'Error' : result;
    updateMemoryDisplay();
}
```

## Step 5: Testing and Deployment

### Local Testing

Always test WebAssembly applications through a web server due to CORS restrictions:

```bash
cd www
python -m http.server 8000
# Open http://localhost:8000
```

### Browser Compatibility

WebAssembly is supported in all modern browsers:
- Chrome 57+
- Firefox 52+
- Safari 11+
- Edge 16+

### Performance Considerations

The calculator demonstrates several performance aspects:

1. **Fast Execution**: C++ compiled to WASM runs near-native speed
2. **Memory Efficiency**: Direct memory access without JavaScript overhead
3. **Optimization**: Emscripten applies various optimizations during compilation

## Step 6: Understanding the Complete System

### Data Flow

1. **User Input**: HTML form captures user input
2. **JavaScript Processing**: Input validation and preparation
3. **WASM Execution**: C++ functions perform calculations
4. **Result Display**: JavaScript updates the DOM

### Memory Management

- **C++ Memory**: Managed by Emscripten's runtime
- **JavaScript Memory**: Standard garbage collection
- **WASM Memory**: Linear memory space shared between C++ and JavaScript

### Error Handling

The system handles errors at multiple levels:
- **Input Validation**: JavaScript checks for valid numbers
- **C++ Error Handling**: Division by zero returns NaN
- **JavaScript Error Handling**: Try-catch blocks for robust operation

## Advanced Concepts

### Memory Management

WebAssembly uses a linear memory model:
- **Heap**: For dynamic allocations
- **Stack**: For function calls and local variables
- **Global Variables**: For persistent state

### Type Conversion

Emscripten automatically handles type conversion:
- **Numbers**: C++ double ↔ JavaScript number
- **Strings**: C++ std::string ↔ JavaScript string
- **Objects**: C++ classes ↔ JavaScript objects

### Performance Optimization

Several techniques improve performance:
- **Compilation Flags**: Optimize for size or speed
- **Memory Management**: Efficient allocation patterns
- **Function Binding**: Minimize JavaScript-WASM calls

## Troubleshooting Common Issues

### Build Errors

1. **Emscripten not found**: Ensure SDK is properly installed and activated
2. **Compilation errors**: Check C++ syntax and includes
3. **Linking errors**: Verify all dependencies are available

### Runtime Errors

1. **CORS errors**: Always use a web server
2. **Module loading errors**: Check file paths and server configuration
3. **Function call errors**: Verify Embind bindings are correct

### Debugging

1. **Console Output**: Use std::cout for C++ debugging
2. **Browser DevTools**: Use JavaScript debugging tools
3. **Source Maps**: Enable for better debugging experience

## Conclusion

This tutorial demonstrates the complete process of creating a WebAssembly application:

1. **Setup**: Installing and configuring the development environment
2. **Development**: Writing C++ code with proper bindings
3. **Compilation**: Converting C++ to WebAssembly
4. **Integration**: Creating a web interface
5. **Testing**: Deploying and testing the application

WebAssembly represents a significant advancement in web technology, enabling high-performance applications while maintaining the security and portability of web platforms. For computer science students, it provides a practical bridge between systems programming and web development, demonstrating real-world applications of fundamental CS concepts.

The calculator example, while simple, illustrates key concepts that apply to more complex applications: memory management, type conversion, error handling, and performance optimization. These skills are directly applicable to larger projects in game development, scientific computing, and other performance-critical web applications.

## Further Learning

- **Advanced Emscripten Features**: Threading, SIMD, file system access
- **Other Languages**: Rust, C#, Go WebAssembly support
- **Performance Optimization**: Profiling and optimization techniques
- **Real-world Applications**: Game engines, CAD applications, scientific computing

This tutorial provides a solid foundation for understanding WebAssembly and its role in modern web development.
