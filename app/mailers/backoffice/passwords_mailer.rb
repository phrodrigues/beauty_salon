module Backoffice
  class PasswordsMailer < ApplicationMailer
    def reset(stylist)
      @stylist = stylist
      mail subject: "Reset your password", to: stylist.email_address
    end
  end
end
