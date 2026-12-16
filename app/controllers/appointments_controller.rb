class AppointmentsController < ApplicationController
  before_action :set_appointment, only: %i[ show edit update destroy cancel ]

  # GET /appointments or /appointments.json
  def index
    # @appointments = Appointment.all
    @appointments = Current.client.appointments.order(starts_at: :desc)
  end

  # GET /appointments/1 or /appointments/1.json
  def show
    respond_to do |format|
      if @appointment
        format.html { render :show }
        format.json { render :show, status: :ok, location: @appointment }
      else
        format.html { redirect_to appointments_path }
        format.json { redirect_to appointments_path }
      end
    end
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
    appointment_data = AppointmentService.create(appointment_params.merge(client_id: Current.client.id))
    @appointment = appointment_data[:appointment]

    respond_to do |format|
      if appointment_data[:success]
        format.html { redirect_to @appointment, notice: "Appointment was successfully created." }
        format.json { render :show, status: :created, location: @appointment }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: appointment_data[:errors], status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /appointments/1 or /appointments/1.json
  def update
    appointment_data = AppointmentService.update(@appointment, appointment_params.merge(client_id: Current.client.id))
    @appointment = appointment_data[:appointment]
    
    respond_to do |format|
      if appointment_data[:success]
        format.html { redirect_to @appointment, notice: "Appointment was successfully updated.", status: :see_other }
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
      format.html { redirect_to appointments_path, notice: "Appointment was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def cancel
    @appointment.canceled!

    respond_to do |format|
      format.html { redirect_to appointments_path, notice: "Appointment was successfully cancelled.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_appointment
      @appointment = Appointment.find_by(id: params.expect(:id), client: Current.client)
    end

    # Only allow a list of trusted parameters through.
    def appointment_params
      params.expect(appointment: [ :client_id, :stylist_id, :service_id, :starts_at, :notes ])
    end
end
