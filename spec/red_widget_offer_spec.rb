require 'spec_helper'
require 'red_widget_offer'
require 'product'

RSpec.describe RedWidgetOffer do
  let(:offer) { RedWidgetOffer.new }
  let(:red_widget) { Product.new('R01', 32.95) }
  let(:green_widget) { Product.new('G01', 24.95) }
  let(:blue_widget) { Product.new('B01', 7.95) }

  describe '#apply' do
    context 'when no red widgets in basket' do
      it 'returns zero discount' do
        products = [green_widget, blue_widget]
        
        expect(offer.apply(products)).to eq(0.0)
      end
    end

    context 'when only one red widget in basket' do
      it 'returns zero discount' do
        products = [red_widget, green_widget]
        
        expect(offer.apply(products)).to eq(0.0)
      end
    end

    context 'when two red widgets in basket' do
      it 'applies half price discount to second widget' do
        products = [red_widget, red_widget]
        expected_discount = red_widget.price / 2
        
        expect(offer.apply(products)).to eq(expected_discount)
      end
    end

    context 'when three red widgets in basket' do
      it 'applies half price discount to one widget only' do
        products = [red_widget, red_widget, red_widget]
        expected_discount = red_widget.price / 2
        
        expect(offer.apply(products)).to eq(expected_discount)
      end
    end

    context 'when four red widgets in basket' do
      it 'applies half price discount to two widgets' do
        products = [red_widget, red_widget, red_widget, red_widget]
        expected_discount = (red_widget.price / 2) * 2
        
        expect(offer.apply(products)).to eq(expected_discount)
      end
    end

    context 'when mixed products including red widgets' do
      it 'only considers red widgets for discount' do
        products = [red_widget, green_widget, red_widget, blue_widget]
        expected_discount = red_widget.price / 2
        
        expect(offer.apply(products)).to eq(expected_discount)
      end
    end
  end

  describe '#applicable?' do
    context 'when less than two red widgets' do
      it 'returns false' do
        expect(offer.applicable?([])).to be false
        expect(offer.applicable?([red_widget])).to be false
        expect(offer.applicable?([green_widget, blue_widget])).to be false
      end
    end

    context 'when two or more red widgets' do
      it 'returns true' do
        expect(offer.applicable?([red_widget, red_widget])).to be true
        expect(offer.applicable?([red_widget, red_widget, red_widget])).to be true
        expect(offer.applicable?([red_widget, green_widget, red_widget])).to be true
      end
    end
  end
end
