class Appointment < ApplicationRecord
  belongs_to :client
  belongs_to :stylist
  belongs_to :service

  enum :status, {
    requested: 0,
    scheduled: 1,
    concluded: 2,
    canceled: 3
  }, default: :requested, validate: true

  ALLOWED_TRANSITIONS = {
    "requested" => %w[scheduled completed canceled],
    "scheduled" => %w[completed canceled],
    "completed" => [],
    "canceled"  => []
  }.freeze

  def schedule
    if ALLOWED_TRANSITIONS.fetch(status, []).include?('scheduled')
      scheduled!
    else
      errors.add(:status, "cannot change from #{status} to scheduled")
    end
  end

  def conclude
    if ALLOWED_TRANSITIONS.fetch(status, []).include?('concluded')
      concluded!
    else
      errors.add(:status, "cannot change from #{status} to concluded")
    end
  end

  def cancel
    if ALLOWED_TRANSITIONS.fetch(status, []).include?('canceled')
      canceled!
    else
      errors.add(:status, "cannot change from #{status} to canceled")
    end
  end

end
