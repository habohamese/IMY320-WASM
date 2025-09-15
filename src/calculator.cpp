#include <emscripten/emscripten.h>
#include <emscripten/bind.h>
#include <cmath>
#include <iostream>

class Calculator {
private:
    double memory;
    
public:
    Calculator() : memory(0.0) {
        std::cout << "Calculator initialised!" << std::endl;
    }
    
    double add(double a, double b) {
        double result = a + b;
        memory = result;
        std::cout << "Added " << a << " + " << b << " = " << result << std::endl;
        return result;
    }
    
    double subtract(double a, double b) {
        double result = a - b;
        memory = result;
        return result;
    }
    
    double multiply(double a, double b) {
        double result = a * b;
        memory = result;
        return result;
    }
    
    double divide(double a, double b) {
        if (b == 0.0) {
            std::cout << "Division by zero!" << std::endl;
            return NAN;
        }
        double result = a / b;
        memory = result;
        return result;
    }
    
    double power(double base, double exponent) {
        double result = std::pow(base, exponent);
        memory = result;
        return result;
    }
    
    double getMemory() const {
        return memory;
    }
    
    void clearMemory() {
        memory = 0.0;
        std::cout << "Memory cleared!" << std::endl;
    }
};

// Standalone function for factorial calculation
double factorial(int n) {
    if (n < 0) return NAN;
    if (n == 0 || n == 1) return 1.0;
    
    double result = 1.0;
    for (int i = 2; i <= n; ++i) {
        result *= i;
    }
    
    std::cout << "Factorial of " << n << " = " << result << std::endl;
    return result;
}

// Bind C++ classes and functions to JavaScript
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
