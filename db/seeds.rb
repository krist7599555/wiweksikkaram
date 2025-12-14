# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Seeding admin user..."

Administrator.find_or_create_by!(email: "krist7599555@gmail.com") do |admin|
  admin.password = "password123"
  admin.password_confirmation = "password123"
  admin.first_name = "Krist"
  admin.last_name = "Ponpairin"
  puts "Created admin with email '#{admin.email}' and password '#{admin.password}'"
end

Administrator.find_or_create_by!(email: "admin@example.com") do |admin|
  admin.password = "password"
  admin.password_confirmation = "password"
  admin.first_name = "Admin"
  admin.last_name = "User"
  puts "Created admin with email '#{admin.email}' and password '#{admin.password}'"
end

puts "Administrator.all"
puts Administrator.all.map { |admin| " - #{admin.id}) #{admin.email} (#{admin.password or "[FILTERED]"}) [#{admin.first_name} #{admin.last_name}]" }
