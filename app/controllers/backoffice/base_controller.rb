module Backoffice
  class BaseController < ActionController::Base
    include BackofficeAuthentication
    layout "backoffice"
  end
end
