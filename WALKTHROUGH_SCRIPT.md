# Gift Card Pair Finder — Technical Walkthrough

## Overview

This project solves a constrained selection problem: given a gift card balance and a list of items with prices, select the combination of items that maximizes value without exceeding the balance.

While the problem itself is simple, the solution attempts to reflect production-oriented design principles: clear separation of concerns, algorithmic awareness, and testing.

## Problem Definition

### Inputs

- A gift card balance (in cents)
- A text file containing item names and prices

### Output

The optimal combination of items whose total price is ≤ the balance

### Example

**Balance:** 2000 cents  
**Items:**
- Candy Bar 500
- Paperback Book 700
- Detergent 1000

**Result:**
Paperback Book (700), Detergent (1000)  
**Total:** 1700

## Design Goals

Before writing code, the following goals guided the design:

- Keep file I/O, algorithm logic, and orchestration separate
- Make the algorithm independently testable
- Allow the solution to evolve (e.g., more than two items)
- Avoid premature complexity, but leave room for scaling

## Architecture

### High-Level Structure

```
app/services/
├── gift_file_parser.rb          # Reads and validates input
├── gift_combination_finder.rb   # Core algorithm logic
└── gift_card_service.rb         # Coordinates workflow

bin/
└── gift_finder                  # Thin CLI entry point
```

Each class has a single responsibility:

- **GiftFileParser:** Parses and validates input data
- **GiftCombinationFinder:** Computes optimal item combinations
- **GiftCardService:** Orchestrates parsing, computation, and output
- **CLI:** Handles user input only

This separation makes it easier to test, reason about, and modify each piece independently.

## Algorithm Strategy

### Problem Characteristics

- For two items, the problem is straightforward
- As the number of items increases, brute force becomes infeasible
- Input size and combination size should influence algorithm choice

### Implemented Approaches

#### 1. Two-Pointer Strategy (Pairs)

Used when selecting exactly two items.

- Items are sorted once
- Two pointers converge toward the optimal pair
- **Time complexity:** O(n log n)

This approach scales well for larger item lists.

#### 2. Dynamic Programming with Pruning (3+ Items)

Used when selecting more than two items or when the dataset grows.

- Builds combinations incrementally
- Prunes branches that exceed the balance
- Avoids full combinatorial explosion

This trades simplicity for scalability when needed.

### Selection Logic

The system chooses the simpler algorithm when possible and switches to the more general solution only when required. This avoids unnecessary complexity for small inputs while remaining flexible.

## Testing Strategy

### Coverage

The test suite includes 37 tests, covering:

- Individual services in isolation
- End-to-end execution through the orchestrator
- Edge cases (empty files, no valid combinations)
- Error conditions (invalid input, missing files)

### Structure

```
spec/services/
├── gift_file_parser_spec.rb
├── gift_combination_finder_spec.rb
└── gift_card_service_spec.rb
```

This structure mirrors the application design and keeps test intent clear.

### Error Handling

The application explicitly handles:

- Invalid file formats
- Missing or unreadable files
- Non-numeric prices
- Cases where no valid combination exists

Errors are surfaced clearly rather than failing silently.

## Execution

### CLI Usage

```bash
# Find best pair
./bin/gift_finder gift_price_list.txt 2000

# Find best combination of 3 items
./bin/gift_finder gift_price_list.txt 5000 3

# Run test suite
bundle exec rspec
```

## Design Trade-offs

Some conscious decisions:

- **Services over modules:** easier to test and evolve
- **CLI kept thin:** logic stays reusable
- **No database:** file input keeps scope appropriate
- **No premature caching:** unnecessary at this scale

These choices favor clarity and extensibility over maximal abstraction.

## Production Considerations

If this were extended beyond a coding exercise:

- Large catalogs could be indexed or cached
- The service could be exposed via an API
- Long-running searches could move to background jobs
- Metrics could track execution time and failure rates

The current structure aims to support these changes without major rewrites.

## Summary

This solution focuses on:

- Clear boundaries between responsibilities
- Algorithms appropriate to the problem size
- Testability and reliability
- Code that can change without cascading impact

The problem itself is small; the emphasis is on writing code with structure that could adapt to a real system.
