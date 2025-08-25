require 'spec_helper'
require 'basket'
require 'product'
require 'product_catalog'
require 'delivery_rule'
require 'red_widget_offer'

RSpec.describe Basket do
  let(:red_widget) { Product.new('R01', 32.95) }
  let(:green_widget) { Product.new('G01', 24.95) }
  let(:blue_widget) { Product.new('B01', 7.95) }
  let(:catalog) { ProductCatalog.new([red_widget, green_widget, blue_widget]) }
  let(:delivery_rule) { DeliveryRule.new }
  let(:red_widget_offer) { RedWidgetOffer.new }

  describe '#initialize' do
    it 'creates empty basket with dependencies' do
      basket = Basket.new(catalog, delivery_rule, [red_widget_offer])
      
      expect(basket.products).to be_empty
    end

    it 'creates basket without offers' do
      basket = Basket.new(catalog, delivery_rule)
      
      expect(basket.products).to be_empty
    end
  end

  describe '#add' do
    let(:basket) { Basket.new(catalog, delivery_rule) }

    context 'when product exists in catalog' do
      it 'adds product to basket' do
        basket.add('R01')
        
        expect(basket.products).to contain_exactly(red_widget)
      end

      it 'allows adding same product multiple times' do
        basket.add('R01')
        basket.add('R01')
        
        expect(basket.products.size).to eq(2)
        expect(basket.products).to all(eq(red_widget))
      end
    end

    context 'when product does not exist in catalog' do
      it 'raises ArgumentError' do
        expect { basket.add('INVALID') }.to raise_error(ArgumentError, "Product with code 'INVALID' not found")
      end
    end
  end

  describe '#total' do
    context 'without offers' do
      let(:basket) { Basket.new(catalog, delivery_rule) }

      it 'calculates total with delivery for small order' do
        basket.add('B01') # $7.95
        
        # Subtotal: $7.95, Delivery: $4.95 (under $50)
        expect(basket.total).to eq(12.90)
      end

      it 'calculates total with reduced delivery for medium order' do
        basket.add('G01') # $24.95
        basket.add('R01') # $32.95

        # Subtotal: $57.90, Delivery: $2.95 (between $50-$90)
        expect(basket.total).to be_within(0.01).of(60.85)
      end

      it 'calculates total with free delivery for large order' do
        basket.add('R01') # $32.95
        basket.add('R01') # $32.95
        basket.add('R01') # $32.95

        # Subtotal: $98.85, Delivery: $0.00 (over $90)
        expect(basket.total).to be_within(0.01).of(98.85)
      end
    end

    context 'with red widget offer' do
      let(:basket) { Basket.new(catalog, delivery_rule, [red_widget_offer]) }

      it 'applies offer discount before calculating delivery' do
        basket.add('R01') # $32.95
        basket.add('R01') # $32.95 (half price = $16.475)
        
        # Subtotal: $65.90, Discount: $16.475, After discount: $49.425
        # Delivery: $4.95 (under $50 after discount)
        expected_total = 65.90 - 16.475 + 4.95
        expect(basket.total).to be_within(0.01).of(expected_total)
      end
    end
  end
end
