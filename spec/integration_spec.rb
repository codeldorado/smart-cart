require 'spec_helper'
require 'basket'
require 'product'
require 'product_catalog'
require 'delivery_rule'
require 'red_widget_offer'

RSpec.describe 'Integration Tests - Provided Test Cases' do
  let(:red_widget) { Product.new('R01', 32.95) }
  let(:green_widget) { Product.new('G01', 24.95) }
  let(:blue_widget) { Product.new('B01', 7.95) }
  let(:catalog) { ProductCatalog.new([red_widget, green_widget, blue_widget]) }
  let(:delivery_rule) { DeliveryRule.new }
  let(:red_widget_offer) { RedWidgetOffer.new }
  let(:basket) { Basket.new(catalog, delivery_rule, [red_widget_offer]) }

  describe 'Test Case 1: B01, G01 -> $37.85' do
    it 'calculates correct total for blue and green widgets' do
      basket.add('B01')  # $7.95
      basket.add('G01')  # $24.95
      
      # Subtotal: $32.90
      # No offers apply
      # Delivery: $4.95 (under $50)
      # Total: $37.85
      expect(basket.total).to be_within(0.01).of(37.85)
    end
  end

  describe 'Test Case 2: R01, R01 -> $54.37' do
    it 'calculates correct total for two red widgets with offer' do
      basket.add('R01')  # $32.95
      basket.add('R01')  # $32.95
      
      # Subtotal: $65.90
      # Red widget offer: -$16.475 (half price on second widget)
      # After discount: $49.425
      # Delivery: $4.95 (under $50 after discount)
      # Total: $54.375 ≈ $54.37
      expect(basket.total).to be_within(0.01).of(54.37)
    end
  end

  describe 'Test Case 3: R01, G01 -> $60.85' do
    it 'calculates correct total for red and green widgets' do
      basket.add('R01')  # $32.95
      basket.add('G01')  # $24.95
      
      # Subtotal: $57.90
      # No offers apply (only one red widget)
      # Delivery: $2.95 (between $50-$90)
      # Total: $60.85
      expect(basket.total).to be_within(0.01).of(60.85)
    end
  end

  describe 'Test Case 4: B01, B01, R01, R01, R01 -> $98.27' do
    it 'calculates correct total for complex basket with multiple items' do
      basket.add('B01')  # $7.95
      basket.add('B01')  # $7.95
      basket.add('R01')  # $32.95
      basket.add('R01')  # $32.95
      basket.add('R01')  # $32.95
      
      # Subtotal: $114.75
      # Red widget offer: -$16.475 (half price on one of the red widgets)
      # After discount: $98.275
      # Delivery: $0.00 (over $90 after discount)
      # Total: $98.275 ≈ $98.27
      expect(basket.total).to be_within(0.01).of(98.27)
    end
  end

  describe 'Additional validation' do
    it 'handles empty basket' do
      # Empty basket should have delivery cost
      expect(basket.total).to eq(4.95)
    end

    it 'handles single item under delivery threshold' do
      basket.add('B01')  # $7.95
      
      # Subtotal: $7.95
      # Delivery: $4.95
      # Total: $12.90
      expect(basket.total).to be_within(0.01).of(12.90)
    end
  end
end
