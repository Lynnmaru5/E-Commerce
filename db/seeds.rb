require 'faker'

# Create an admin user for development
AdminUser.find_or_create_by!(email: 'admin@example.com') do |admin|
  admin.password = 'password'
  admin.password_confirmation = 'password'
end if Rails.env.development?

# Seed categories
categories = %w[Laptops Smartphones Tablets Accessories Monitors Keyboards Mice].map do |name|
  Category.find_or_create_by!(name: name)
end

# Seed tech-related products
products = [
  { name: "MacBook Pro 16-inch", description: "A high-performance laptop for professionals.", price: 2499.99, stock: 10 },
  { name: "iPhone 14 Pro", description: "The latest smartphone with advanced camera features.", price: 1099.99, stock: 20 },
  { name: "Samsung Galaxy Tab S8", description: "A versatile tablet for work and entertainment.", price: 799.99, stock: 15 },
  { name: "Sony WH-1000XM5 Headphones", description: "Noise-canceling headphones with superior sound quality.", price: 399.99, stock: 25 },
  { name: "Dell UltraSharp 27 Monitor", description: "A 4K monitor with stunning color accuracy.", price: 699.99, stock: 12 },
  { name: "Logitech MX Master 3 Mouse", description: "An ergonomic mouse with advanced features.", price: 99.99, stock: 30 },
  { name: "Corsair K95 RGB Keyboard", description: "A mechanical keyboard with customizable RGB lighting.", price: 199.99, stock: 18 },
  { name: "Apple AirPods Pro", description: "Wireless earbuds with active noise cancellation.", price: 249.99, stock: 40 },
  { name: "Razer Blade 15", description: "A powerful gaming laptop with a sleek design.", price: 2199.99, stock: 8 },
  { name: "Google Pixel 7", description: "A smartphone with the latest Android features.", price: 899.99, stock: 22 }
]

products.each do |product_data|
  product = Product.find_or_create_by!(name: product_data[:name]) do |p|
    p.description = product_data[:description]
    p.price = product_data[:price]
    p.stock = product_data[:stock]
  end

  # Associate the product with random categories
  product.categories << categories.sample(rand(1..categories.size))
end