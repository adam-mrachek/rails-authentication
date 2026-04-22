class SessionsController < ApplicationController
  def index
    session[:visit_count] += 1
    render plain: "session: #{session.inspect}", status: :ok
  end

  def create
    user = User.find_by(email: params[:email])

    if user && user.password == params[:password]
      session[:user_id] = user.id
      pp session
      render plain: "Logged in successfully.", status: :ok
    else
      flash.now[:alert] = "Invalid email or password."
      render plain: "Invalid email or password.", status: :unprocessable_entity
    end
  end
end
