require 'faker'

# Create an admin user for development
AdminUser.find_or_create_by!(email: 'admin@example.com') do |admin|
  admin.password = 'password'
  admin.password_confirmation = 'password'
end if Rails.env.development?

# Seed categories
categories = %w[Laptops Phones Tablets Accessories].map do |name|
  Category.find_or_create_by!(name: name)
end

# Seed products and associate them with categories
10.times do
  product = Product.find_or_create_by!(name: Faker::Commerce.product_name) do |p|
    p.description = Faker::Lorem.paragraph
    p.price = Faker::Commerce.price(range: 10..1000)
    p.stock = rand(1..50)
  end

  # Associate the product with random categories
  product.categories << categories.sample(rand(1..categories.size))
end