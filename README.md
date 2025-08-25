# Acme Widget Co - Shopping Basket

A Ruby proof of concept shopping basket system for Acme Widget Co, demonstrating clean architecture principles and extensible design patterns.

## Overview

This system implements a shopping basket that handles:
- Product catalog management
- Delivery cost calculation based on order total
- Special offers (starting with "buy one red widget, get second half price")
- Total calculation with all rules applied

## Products

| Product      | Code | Price  |
|--------------|------|--------|
| Red Widget   | R01  | $32.95 |
| Green Widget | G01  | $24.95 |
| Blue Widget  | B01  | $7.95  |

## Delivery Rules

- Orders under $50: $4.95 delivery
- Orders under $90: $2.95 delivery  
- Orders $90 or more: Free delivery

## Special Offers

- **Red Widget Offer**: Buy one red widget, get the second half price

## Setup

```bash
bundle install
```

## Running Tests

```bash
bundle exec rspec
```

## Usage

*Usage examples will be added as implementation progresses*

## Architecture

*Architecture details will be documented as implementation progresses*
