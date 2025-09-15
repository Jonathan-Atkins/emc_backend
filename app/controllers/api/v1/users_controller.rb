class Api::V1::UsersController < ApplicationController
  def index
    # dashboard
  end

  def show
    # user profile 
  end

  def create
    # user will create 
    # welcome email goes out 
    # serialize user back to FE
  end

  def update
    # user will fill out intake form
    # run the jobsearch job with builtin link 
    # serialize searched jobs back to the FE
  end

  def destroy
    # deactivate user 
    # send sorry to see you go email
    # send comeback email monthly until unsubscribes 
  end
end
