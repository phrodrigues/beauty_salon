class Current < ActiveSupport::CurrentAttributes
  attribute :session, :backoffice_session
  delegate :client, to: :session, allow_nil: true
  delegate :stylist, to: :backoffice_session, allow_nil: true
end
