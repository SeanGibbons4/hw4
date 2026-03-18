class UsersController < ApplicationController
  skip_before_action :require_login

  def new
  end

  def create
    @user = User.new
    @user["username"] = params["username"]
    @user["email"] = params["email"]
    @user.password = params["password"]
    @user.save
    session["user_id"] = @user["id"]
    redirect_to "/"
  end
end
