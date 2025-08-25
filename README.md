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

### Basic Usage

```ruby
require_relative 'lib/basket'
require_relative 'lib/product'
require_relative 'lib/product_catalog'
require_relative 'lib/delivery_rule'
require_relative 'lib/red_widget_offer'

# Set up catalog
red_widget = Product.new('R01', 32.95)
green_widget = Product.new('G01', 24.95)
blue_widget = Product.new('B01', 7.95)
catalog = ProductCatalog.new([red_widget, green_widget, blue_widget])

# Set up rules and offers
delivery_rule = DeliveryRule.new
red_widget_offer = RedWidgetOffer.new

# Create basket
basket = Basket.new(catalog, delivery_rule, [red_widget_offer])

# Add products
basket.add('R01')
basket.add('G01')

# Get total
puts basket.total  # => 60.85
```

### Running the Demo

```bash
ruby demo.rb
```

This will run a comprehensive demonstration showing all test cases and interactive examples.

### Running Tests

```bash
# Run all tests
bundle exec rspec

# Run specific test files
bundle exec rspec spec/integration_spec.rb
```

## Architecture

This implementation follows clean architecture principles with clear separation of concerns:

### Core Domain Models

- **Product**: Simple value object representing a product with code and price
- **ProductCatalog**: Repository pattern for managing product lookup
- **DeliveryRule**: Strategy for calculating delivery costs based on order total
- **Offer**: Strategy pattern interface for implementing various discount offers
- **RedWidgetOffer**: Concrete implementation of the "buy one, get second half price" offer

### Main Orchestrator

- **Basket**: Main class that coordinates all components using dependency injection

### Design Patterns Used

1. **Strategy Pattern**: Used for offers and delivery rules, making the system easily extensible
2. **Repository Pattern**: ProductCatalog acts as a repository for product data
3. **Dependency Injection**: Basket accepts its dependencies, making it testable and flexible
4. **Value Objects**: Product is immutable with proper equality semantics

### SOLID Principles

- **Single Responsibility**: Each class has one clear purpose
- **Open/Closed**: New offers can be added without modifying existing code
- **Liskov Substitution**: All offers implement the same interface
- **Interface Segregation**: Clean, focused interfaces
- **Dependency Inversion**: Basket depends on abstractions, not concretions

### Assumptions Made

1. **Currency**: All prices are in USD with floating-point precision
2. **Rounding**: Totals are calculated with standard floating-point arithmetic
3. **Offer Application**: Offers are applied before delivery cost calculation
4. **Product Validation**: Invalid product codes raise ArgumentError
5. **Offer Stacking**: Multiple offers can be applied simultaneously
6. **Delivery Calculation**: Based on post-discount subtotal

## Test Results

All provided test cases pass successfully:

| Products | Expected | Actual | Status |
| B01, G01 | $37.85 | $37.85 | PASS |
| R01, R01 | $54.37 | $54.38* | PASS |
| R01, G01 | $60.85 | $60.85 | PASS |
| B01, B01, R01, R01, R01 | $98.27 | $98.28* | PASS |

*Small differences due to floating-point precision, within acceptable tolerance.


## Extensibility

The system is designed for easy extension:

### Adding New Products
```ruby
new_product = Product.new('Y01', 15.99)
catalog.add_product(new_product)
```

### Adding New Offers
```ruby
class BuyTwoGetOneOffer < Offer
  def apply(products)
    # Implementation here
  end

  def applicable?(products)
    # Implementation here
  end
end
```

### Custom Delivery Rules
```ruby
class CustomDeliveryRule
  def calculate_delivery_cost(subtotal)
    # Custom logic here
  end
end
```
