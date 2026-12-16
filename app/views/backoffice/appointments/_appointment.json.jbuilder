json.extract! appointment, :id, :name, :email_address, :specialty, :active, :created_at, :updated_at
json.url backoffice_appointment_url(appointment, format: :json)
