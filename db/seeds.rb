# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# User.create!(email_address: "admin@salon.com", password: "password123", password_confirmation: "password123")

st1 = Stylist.create!(name: "Leila", email_address: "leila@salon.com", password: "p123", password_confirmation: "p123", specialty: "all")

c1 = Client.create!(name: "Sandra", email_address: "sandra@email.com", password: "password123", password_confirmation: "password123", phone: "12345678")
c2 = Client.create!(name: "Rosa", email_address: "rosa@email.com", password: "password456", password_confirmation: "password456", phone: "12345679")
c3 = Client.create!(name: "Madalena", email_address: "madalena@email.com", password: "password789", password_confirmation: "password789", phone: "12345610")

s1 = Service.create!(name: "Cabelo", description: "Faz o cabelo", price: 100.00, duration_minutes: 60)
s2 = Service.create!(name: "Unhas", description: "Faz as unhas", price: 50.00, duration_minutes: 60)

Appointment.create!(client: c1, stylist: st1, service: s1, starts_at: 2.days.from_now)
Appointment.create!(client: c1, stylist: st1, service: s2, starts_at: 3.days.from_now)
Appointment.create!(client: c2, stylist: st1, service: s1, starts_at: 1.days.from_now)
Appointment.create!(client: c3, stylist: st1, service: s1, starts_at: 4.days.from_now)