require 'spec_helper'
require 'delivery_rule'

RSpec.describe DeliveryRule do
  let(:delivery_rule) { DeliveryRule.new }

  describe '#calculate_delivery_cost' do
    context 'when subtotal is under $50' do
      it 'charges $4.95 delivery' do
        expect(delivery_rule.calculate_delivery_cost(49.99)).to eq(4.95)
        expect(delivery_rule.calculate_delivery_cost(25.00)).to eq(4.95)
        expect(delivery_rule.calculate_delivery_cost(0.01)).to eq(4.95)
      end
    end

    context 'when subtotal is $50 to $89.99' do
      it 'charges $2.95 delivery' do
        expect(delivery_rule.calculate_delivery_cost(50.00)).to eq(2.95)
        expect(delivery_rule.calculate_delivery_cost(75.50)).to eq(2.95)
        expect(delivery_rule.calculate_delivery_cost(89.99)).to eq(2.95)
      end
    end

    context 'when subtotal is $90 or more' do
      it 'charges no delivery fee' do
        expect(delivery_rule.calculate_delivery_cost(90.00)).to eq(0.0)
        expect(delivery_rule.calculate_delivery_cost(100.00)).to eq(0.0)
        expect(delivery_rule.calculate_delivery_cost(500.00)).to eq(0.0)
      end
    end

    context 'edge cases' do
      it 'handles exact threshold values correctly' do
        expect(delivery_rule.calculate_delivery_cost(49.99)).to eq(4.95)
        expect(delivery_rule.calculate_delivery_cost(50.00)).to eq(2.95)
        expect(delivery_rule.calculate_delivery_cost(89.99)).to eq(2.95)
        expect(delivery_rule.calculate_delivery_cost(90.00)).to eq(0.0)
      end
    end
  end
end
