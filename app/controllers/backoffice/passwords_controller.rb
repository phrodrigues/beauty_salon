module Backoffice
  class PasswordsController < ::Backoffice::ApplicationController
    allow_unauthenticated_backoffice_access
    before_action :set_stylist_by_token, only: %i[ edit update ]
    rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_backoffice_password_path, alert: "Try again later." }

    def new
    end

    def create
      if stylist = Stylist.find_by(email_address: params[:email_address])
        Backoffice::PasswordsMailer.reset(client).deliver_later
      end

      redirect_to new_backoffice_session_path, notice: "Password reset instructions sent (if user with that email address exists)."
    end

    def edit
    end

    def update
      if @stylist.update(params.permit(:password, :password_confirmation))
        @stylist.sessions.destroy_all
        redirect_to new_backoffice_session_path, notice: "Password has been reset."
      else
        redirect_to edit_backoffice_password_path(params[:token]), alert: "Passwords did not match."
      end
    end

    private
      def set_stylist_by_token
        @stylist = Stylist.find_by_password_reset_token!(params[:token])
      rescue ActiveSupport::MessageVerifier::InvalidSignature
        redirect_to new_backoffice_password_path, alert: "Password reset link is invalid or has expired."
      end
  end
end

