require_relative 'product'

# Manages the product catalog and provides lookup functionality
class ProductCatalog
  def initialize(products = [])
    @products = products.each_with_object({}) { |product, hash| hash[product.code] = product }
  end

  def find_by_code(code)
    @products[code]
  end

  def add_product(product)
    @products[product.code] = product
  end

  def all_products
    @products.values
  end

  def product_exists?(code)
    @products.key?(code)
  end
end
