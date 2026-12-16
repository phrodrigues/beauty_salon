module Backoffice
  class StylistsController < ::Backoffice::ApplicationController
    before_action :set_stylist, only: %i[ show edit update destroy ]

    # GET /stylists or /stylists.json
    def index
      @stylists = Stylist.all
    end

    # GET /stylists/1 or /stylists/1.json
    def show
    end

    # GET /stylists/new
    def new
      @stylist = Stylist.new
    end

    # GET /stylists/1/edit
    def edit
    end

    # POST /stylists or /stylists.json
    def create
      @stylist = Stylist.new(stylist_params)

      respond_to do |format|
        if @stylist.save
          format.html { redirect_to @stylist, notice: "Stylist was successfully created." }
          format.json { render :show, status: :created, location: @stylist }
        else
          format.html { render :new, status: :unprocessable_content }
          format.json { render json: @stylist.errors, status: :unprocessable_content }
        end
      end
    end

    # PATCH/PUT /stylists/1 or /stylists/1.json
    def update
      respond_to do |format|
        if @stylist.update(stylist_params)
          format.html { redirect_to @stylist, notice: "Stylist was successfully updated.", status: :see_other }
          format.json { render :show, status: :ok, location: @stylist }
        else
          format.html { render :edit, status: :unprocessable_content }
          format.json { render json: @stylist.errors, status: :unprocessable_content }
        end
      end
    end

    # DELETE /stylists/1 or /stylists/1.json
    def destroy
      @stylist.destroy!

      respond_to do |format|
        format.html { redirect_to stylists_path, notice: "Stylist was successfully destroyed.", status: :see_other }
        format.json { head :no_content }
      end
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_stylist
        @stylist = Stylist.find(params.expect(:id))
      end

      # Only allow a list of trusted parameters through.
      def stylist_params
        params.expect(stylist: [ :client_id, :stylist_id, :service_id, :starts_at, :status, :notes ])
      end
  end
end

