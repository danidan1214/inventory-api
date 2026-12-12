admin = User.create!(name: "Inventory Admin", email: "admin@inventory.local", password: "password123", role: "admin")
manager = User.create!(name: "Ops Manager", email: "manager@inventory.local", password: "password123", role: "manager")

categories = %w[Electronics Hardware Packaging].map { |name| Category.create!(name: name) }
suppliers = [
  Supplier.create!(name: "Andes Supply Co.", contact_email: "sales@andes.example", country: "Peru"),
  Supplier.create!(name: "Nordic Parts AB", contact_email: "orders@nordic.example", country: "Sweden")
]
warehouses = [
  Warehouse.create!(name: "Lima Central", code: "WH-01", city: "Lima", country: "Peru"),
  Warehouse.create!(name: "Guayaquil Hub", code: "WH-02", city: "Guayaquil", country: "Ecuador")
]

25.times do |i|
  product = Product.create!(
    sku: "SKU-#{1000 + i}",
    name: "Product #{i + 1}",
    unit_price: 10 + i,
    low_stock_threshold: 15,
    category: categories.sample,
    supplier: suppliers.sample
  )
  warehouses.each do |warehouse|
    StockItem.create!(product: product, warehouse: warehouse, quantity: rand(5..80))
  end
end

puts "Seeded #{Product.count} products, #{Warehouse.count} warehouses and #{User.count} users"
