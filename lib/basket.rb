require_relative 'product_catalog'
require_relative 'delivery_rule'

# Main shopping basket class that orchestrates product management,
# offer application, and total calculation
class Basket
  attr_reader :products

  def initialize(catalog, delivery_rule, offers = [])
    @catalog = catalog
    @delivery_rule = delivery_rule
    @offers = offers
    @products = []
  end

  def add(product_code)
    product = @catalog.find_by_code(product_code)
    raise ArgumentError, "Product with code '#{product_code}' not found" unless product
    
    @products << product
  end

  def total
    subtotal = calculate_subtotal
    discount = calculate_total_discount
    delivery_cost = @delivery_rule.calculate_delivery_cost(subtotal - discount)
    
    subtotal - discount + delivery_cost
  end

  private

  def calculate_subtotal
    @products.sum(&:price)
  end

  def calculate_total_discount
    @offers.sum { |offer| offer.apply(@products) }
  end
end
