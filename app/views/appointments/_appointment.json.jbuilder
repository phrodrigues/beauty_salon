json.extract! appointment, :id, :client_id, :stylist_id, :service_id, :starts_at, :status, :notes, :created_at, :updated_at
json.url appointment_url(appointment, format: :json)
