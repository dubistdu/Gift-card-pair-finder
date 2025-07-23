# Gift Card Pair Finder

This Ruby CLI tool finds the best pair of items from a given price list that comes closest to — but does not exceed — the balance on a gift card.

## Installation

1. Clone this repository
2. Install dependencies
```
cd gift-card-pair-finder-jfrantz
bundle
```

## Requirements

- Ruby
- Bundler

## Testing

**Run the test suite:**
```
bundle exec rspec
```

## Task

Given:
- A gift card balance (in cents)
- A text file containing a list of items and their prices (also in cents), one per line, separated by commas

Goal:
- Find two **distinct** items whose total price is **equal to or just under the gift card balance**
- If no such pair exists, print `"Not possible"`

---

## Input File Format

Each line in the file must follow this format:

**Example:**

Candy Bar,500

Yoga Mat,1500

Bluetooth Stereo,6000

Prices must be integers in cents (e.g., `1500` = $15.00).

## Usage

### Run the program from the terminal:
```
ruby gift_card.rb <filename> <gift_card_balance_in_cents>
```
### Example (using the provided file):
```
ruby gift_card.rb gift_price_list.txt 2000
```

### Expected Output from the example:

Candy Bar 500, Yoga Mat 1500

**If no valid pair exists:**

Not possible