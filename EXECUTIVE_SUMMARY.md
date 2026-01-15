# Gift Card Pair Finder - Executive Summary

## Overview

A Ruby CLI application that finds optimal item combinations within a gift card balance, refactored from a monolithic script into a service-oriented architecture.

## Approach

### **Clean Architecture**
- Separated concerns into 3 focused service objects
- Single Responsibility Principle throughout
- Designed for testability, maintainability, and extensibility

### **Performance Optimization**
- Two-pointer algorithm (O(n log n)) for pairs
- Dynamic programming with pruning for larger combinations
- Algorithm selection based on problem size

### **Quality Assurance**
- 37 test cases
- Core functionality coverage
- Edge cases and error handling tested

### **Production Considerations**
- Scalability considerations
- Error handling and validation
- Structured code organization
- Documentation

## Why This Matters

While the problem is straightforward, the solution attempts to demonstrate:
- **Engineering practices** - Beyond just "making it work"
- **Maintainability focus** - Code structured for team collaboration
- **Performance awareness** - Consideration of scalability
- **Quality focus** - Testing and error handling

## Technical Highlights

- **Service Objects Architecture** - Separation of concerns
- **Algorithm Selection** - Approach varies based on problem size
- **Testing** - Test suite covering edge cases
- **Production Considerations** - Real-world factors considered

## Project Structure

```
app/services/
├── gift_file_parser.rb      # File I/O and validation
├── gift_combination_finder.rb # Core algorithm logic
└── gift_card_service.rb     # Orchestration layer

bin/
└── gift_finder             # CLI entry point

spec/services/              # Test suite
```


