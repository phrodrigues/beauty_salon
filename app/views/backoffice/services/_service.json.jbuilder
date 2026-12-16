json.extract! service, :id, :name, :description, :price, :duration_minutes, :created_at, :updated_at
json.url backoffice_service_url(service, format: :json)
