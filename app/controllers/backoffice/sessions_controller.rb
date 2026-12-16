module Backoffice
  class SessionsController < BaseController
    allow_unauthenticated_backoffice_access only: %i[new create]

    def new
    end

    def create
      if stylist_user = Stylist.authenticate_by(params.permit(:email_address, :password))
        start_new_backoffice_session_for(stylist_user)
        redirect_to session.delete(:return_to_after_authenticating) || backoffice_root_path
      else
        redirect_to new_backoffice_session_path, alert: "Invalid email or password."
      end
    end

    def destroy
      terminate_backoffice_session
      redirect_to new_backoffice_session_path, status: :see_other
    end
  end
end
