module Backoffice
  class AppointmentsController < ::Backoffice::ApplicationController
    before_action :set_appointment, only: %i[ show edit update destroy schedule conclude cancel ]

    # GET /appointments or /appointments.json
    def index
      @appointments = Appointment.all
    end

    # GET /appointments/1 or /appointments/1.json
    def show
    end

    # GET /appointments/new
    def new
      @appointment = Appointment.new
    end

    # GET /appointments/1/edit
    def edit
    end

    # POST /appointments or /appointments.json
    def create
      appointment_data = AppointmentService.create(appointment_params)
      @appointment = appointment_data[:appointment]

      respond_to do |format|
        if appointment_data[:success]
          format.html { redirect_to [:backoffice, @appointment], notice: "Appointment was successfully created." }
          format.json { render :show, status: :created, location: @appointment }
        else
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: appointment_data[:errors], status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /appointments/1 or /appointments/1.json
    def update
      appointment_data = AppointmentService.update(@appointment, appointment_params, true)
      @appointment = appointment_data[:appointment]
      
      respond_to do |format|
        if appointment_data[:success]
          format.html { redirect_to [:backoffice, @appointment], notice: "Appointment was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: @appointment }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: appointment_data[:errors], status: :unprocessable_content }
        end
      end
    end

    # DELETE /appointments/1 or /appointments/1.json
    def destroy
      @appointment.destroy!

      respond_to do |format|
        format.html { redirect_to backoffice_appointments_path, notice: "Appointment was successfully destroyed.", status: :see_other }
        format.json { head :no_content }
      end
    end

    def schedule
      @appointment.schedule

      respond_to do |format|
        format.html { redirect_to backoffice_appointments_path, notice: "Appointment was successfully scheduled.", status: :see_other }
        format.json { head :no_content }
      end
    end

    def conclude
      @appointment.conclude

      respond_to do |format|
        format.html { redirect_to backoffice_appointments_path, notice: "Appointment was successfully completed.", status: :see_other }
        format.json { head :no_content }
      end
    end

    def cancel
      @appointment.cancel

      respond_to do |format|
        format.html { redirect_to backoffice_appointments_path, notice: "Appointment was successfully canceled.", status: :see_other }
        format.json { head :no_content }
      end
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_appointment
        @appointment = Appointment.find(params.expect(:id))
      end

      # Only allow a list of trusted parameters through.
      def appointment_params
        params.expect(appointment: [ :client_id, :stylist_id, :service_id, :starts_at, :notes ])
      end
  end
end