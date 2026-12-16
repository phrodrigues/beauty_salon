module BackofficeAuthentication
  extend ActiveSupport::Concern

  included do
    before_action :require_backoffice_authentication
    helper_method :backoffice_authenticated?
  end

  class_methods do
    def allow_unauthenticated_backoffice_access(**options)
      skip_before_action :require_backoffice_authentication, **options
    end
  end

  private

  def backoffice_authenticated?
    resume_backoffice_session
  end

  def require_backoffice_authentication
    resume_backoffice_session || request_backoffice_authentication
  end

  def resume_backoffice_session
    Current.backoffice_session ||= find_backoffice_session_by_cookie
  end

  def find_backoffice_session_by_cookie
    BackofficeSession.find_by(id: cookies.signed[:backoffice_session_id]) if cookies.signed[:backoffice_session_id]
  end

  def request_backoffice_authentication
    session[:return_to_after_authenticating] = request.url
    redirect_to new_backoffice_session_path
  end

  def start_new_backoffice_session_for(stylist_user)
    stylist_user.backoffice_sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip).tap do |backoffice_session|
      Current.backoffice_session = backoffice_session
      cookies.signed.permanent[:backoffice_session_id] = { value: backoffice_session.id, httponly: true, same_site: :lax }
    end
  end

  def terminate_backoffice_session
    Current.backoffice_session.destroy
    cookies.delete(:backoffice_session_id)
  end
end
