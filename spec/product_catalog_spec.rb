require 'spec_helper'
require 'product_catalog'
require 'product'

RSpec.describe ProductCatalog do
  let(:red_widget) { Product.new('R01', 32.95) }
  let(:green_widget) { Product.new('G01', 24.95) }
  let(:blue_widget) { Product.new('B01', 7.95) }

  describe '#initialize' do
    it 'creates empty catalog when no products provided' do
      catalog = ProductCatalog.new
      
      expect(catalog.all_products).to be_empty
    end

    it 'creates catalog with provided products' do
      catalog = ProductCatalog.new([red_widget, green_widget])
      
      expect(catalog.all_products).to contain_exactly(red_widget, green_widget)
    end
  end

  describe '#find_by_code' do
    let(:catalog) { ProductCatalog.new([red_widget, green_widget]) }

    it 'returns product when code exists' do
      expect(catalog.find_by_code('R01')).to eq(red_widget)
      expect(catalog.find_by_code('G01')).to eq(green_widget)
    end

    it 'returns nil when code does not exist' do
      expect(catalog.find_by_code('INVALID')).to be_nil
    end
  end

  describe '#add_product' do
    let(:catalog) { ProductCatalog.new }

    it 'adds product to catalog' do
      catalog.add_product(red_widget)
      
      expect(catalog.find_by_code('R01')).to eq(red_widget)
      expect(catalog.all_products).to include(red_widget)
    end

    it 'replaces existing product with same code' do
      catalog.add_product(red_widget)
      new_red_widget = Product.new('R01', 35.00)
      catalog.add_product(new_red_widget)
      
      expect(catalog.find_by_code('R01')).to eq(new_red_widget)
      expect(catalog.all_products.size).to eq(1)
    end
  end

  describe '#product_exists?' do
    let(:catalog) { ProductCatalog.new([red_widget]) }

    it 'returns true when product exists' do
      expect(catalog.product_exists?('R01')).to be true
    end

    it 'returns false when product does not exist' do
      expect(catalog.product_exists?('INVALID')).to be false
    end
  end

  describe '#all_products' do
    it 'returns all products in catalog' do
      catalog = ProductCatalog.new([red_widget, green_widget, blue_widget])
      
      expect(catalog.all_products).to contain_exactly(red_widget, green_widget, blue_widget)
    end
  end
end
