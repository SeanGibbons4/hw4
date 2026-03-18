class ApplicationController < ActionController::Base
  before_action :current_user
  before_action :require_login

  def current_user
    @current_user = User.find_by("id" => session["user_id"]) if session["user_id"]
  end

  def require_login
    unless @current_user
      redirect_to "/login", alert: "Please log in first."
    end
  end
end
