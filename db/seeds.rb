# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb

puts "Cleaning database..."

OrderItem.destroy_all
Order.destroy_all
CartItem.destroy_all
Cart.destroy_all
Stock.destroy_all
Product.destroy_all
Category.destroy_all
User.destroy_all

puts "Creating users..."

User.create!(
  name: "Admin",
  email: "admin@systemshop.com",
  password: "123456",
  password_confirmation: "123456",
  role: :admin
)

User.create!(
  name: "Customer",
  email: "customer@systemshop.com",
  password: "123456",
  password_confirmation: "123456",
  role: :customer
)

puts "Creating categories..."

electronics = Category.create!(
  name: "Eletrônicos",
  description: "Produtos eletrônicos e tecnologia"
)

games = Category.create!(
  name: "Games",
  description: "Jogos e acessórios gamers"
)

books = Category.create!(
  name: "Livros",
  description: "Livros de tecnologia e programação"
)

puts "Creating products..."

notebook = Product.create!(
  name: "Notebook Gamer",
  description: "Notebook com RTX e 32GB RAM",
  price: 5999.99,
  sku: "NOTE-001",
  category: electronics
)

mouse = Product.create!(
  name: "Mouse Logitech",
  description: "Mouse gamer sem fio",
  price: 299.90,
  sku: "MOUSE-001",
  category: games
)

keyboard = Product.create!(
  name: "Teclado Mecânico",
  description: "Teclado RGB mecânico",
  price: 499.90,
  sku: "KEYB-001",
  category: games
)

ruby_book = Product.create!(
  name: "Livro Ruby on Rails",
  description: "Aprenda Rails do zero ao avançado",
  price: 149.90,
  sku: "BOOK-001",
  category: books
)

puts "Creating stocks..."

Stock.create!(product: notebook, quantity: 10)
Stock.create!(product: mouse, quantity: 20)
Stock.create!(product: keyboard, quantity: 15)
Stock.create!(product: ruby_book, quantity: 30)

puts "Seeds created successfully!"
