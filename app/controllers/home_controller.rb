class HomeController < ApplicationController
  def index
  end
  
  def clients
    @clients = Client.all
  end
end