json.extract! client, :id, :name, :email_address, :phone, :notes, :created_at, :updated_at
json.url backoffice_client_url(client, format: :json)
