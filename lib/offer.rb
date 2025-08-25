# Base interface for all offers
# Offers calculate discounts based on the products in the basket
class Offer
  def apply(products)
    raise NotImplementedError, "Subclasses must implement the apply method"
  end

  def applicable?(products)
    raise NotImplementedError, "Subclasses must implement the applicable? method"
  end
end
