require 'spec_helper'
require 'product'

RSpec.describe Product do
  describe '#initialize' do
    it 'creates a product with code and price' do
      product = Product.new('R01', 32.95)
      
      expect(product.code).to eq('R01')
      expect(product.price).to eq(32.95)
    end
  end

  describe '#==' do
    it 'returns true for products with same code and price' do
      product1 = Product.new('R01', 32.95)
      product2 = Product.new('R01', 32.95)
      
      expect(product1).to eq(product2)
    end

    it 'returns false for products with different codes' do
      product1 = Product.new('R01', 32.95)
      product2 = Product.new('G01', 32.95)
      
      expect(product1).not_to eq(product2)
    end

    it 'returns false for products with different prices' do
      product1 = Product.new('R01', 32.95)
      product2 = Product.new('R01', 24.95)
      
      expect(product1).not_to eq(product2)
    end

    it 'returns false when comparing with non-Product object' do
      product = Product.new('R01', 32.95)
      
      expect(product).not_to eq('not a product')
    end
  end

  describe '#hash' do
    it 'returns same hash for equal products' do
      product1 = Product.new('R01', 32.95)
      product2 = Product.new('R01', 32.95)
      
      expect(product1.hash).to eq(product2.hash)
    end
  end
end
