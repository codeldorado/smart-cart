# Calculates delivery cost based on order total using tiered pricing
class DeliveryRule
  DELIVERY_TIERS = [
    { threshold: 90.0, cost: 0.0 },    # Free delivery for $90+
    { threshold: 50.0, cost: 2.95 },   # $2.95 for $50-$89.99
    { threshold: 0.0, cost: 4.95 }     # $4.95 for under $50
  ].freeze

  def calculate_delivery_cost(subtotal)
    tier = DELIVERY_TIERS.find { |t| subtotal >= t[:threshold] }
    tier[:cost]
  end
end
