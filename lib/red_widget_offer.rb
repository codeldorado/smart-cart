require_relative 'offer'

# Implements "buy one red widget, get the second half price" offer
class RedWidgetOffer < Offer
  RED_WIDGET_CODE = 'R01'.freeze

  def apply(products)
    red_widgets = products.select { |product| product.code == RED_WIDGET_CODE }
    return 0.0 if red_widgets.length < 2

    # Calculate discount for every second red widget
    discounted_widgets = red_widgets.length / 2
    discount_per_widget = red_widgets.first.price / 2
    discounted_widgets * discount_per_widget
  end

  def applicable?(products)
    red_widget_count = products.count { |product| product.code == RED_WIDGET_CODE }
    red_widget_count >= 2
  end
end
