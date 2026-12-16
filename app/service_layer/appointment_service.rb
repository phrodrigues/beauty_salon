class AppointmentService

  # attr_accessor :stylist, :starts_at, :status

  # def initialize(stylist, starts_at, status = "pending")
  #   @stylist = stylist
  #   @starts_at = starts_at
  #   @status = status
  # end

  class << self
    def create(appointment_params = {})
      stylist_id = appointment_params[:stylist_id]
      starts_at = appointment_params[:starts_at].to_time

      appointment = Appointment.new(appointment_params)
      if stylist_already_booked?(stylist_id, starts_at)
        return { success: false, appointment: appointment, errors: "Stylist already booked" }
      else
        success = appointment.save
        return { success: success, appointment: appointment, errors: appointment.errors }
      end
    end

    def update(appointment, appointment_params = {}, is_stylist = false)
      stylist_id = appointment_params[:stylist_id]
      starts_at = appointment_params[:starts_at].to_time

      if not is_stylist and
         starts_at != appointment.starts_at and
         (Time.now + 2.days) >= appointment.starts_at
        return { success: false, appointment: appointment, errors: "Appointments can only be changed up to 2 days before the date" }
      end

      if stylist_already_booked?(stylist_id, starts_at)
        return { success: false, appointment: appointment, errors: "Stylist already booked" }
      else
        success = appointment.update(appointment_params)
        return { success: success, appointment: appointment, errors: appointment.errors }
      end
    end

    private

    def stylist_already_booked?(stylist_id, starts_at)
      Appointment.scheduled.where(
        status: [:requested, :scheduled],
        stylist_id: stylist_id,
        starts_at: (starts_at - 30.minutes)..(starts_at + 30.minutes)
      ).any?
    end
  end
end

