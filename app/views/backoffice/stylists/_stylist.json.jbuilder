json.extract! stylist, :id, :client_id, :stylist_id, :service_id, :starts_at, :status, :notes, :created_at, :updated_at
json.url backoffice_stylist_url(stylist, format: :json)
