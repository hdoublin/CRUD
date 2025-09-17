class Api::V1::ClientsController < ApplicationController
  before_action :set_client, only: [:show, :update, :destroy]
  
  # GET /api/v1/clients
  # Supports filtering by name and email
  # Example: /api/v1/clients?name=john&email=gmail
  def index
    @clients = Client.all
    @clients = @clients.by_name(params[:name]) if params[:name].present?
    @clients = @clients.by_email(params[:email]) if params[:email].present?
    
    render json: {
      clients: @clients.map(&method(:client_json)),
      total: @clients.count,
      filters: {
        name: params[:name],
        email: params[:email]
      }
    }
  end
  
  # GET /api/v1/clients/1
  def show
    render json: { client: client_json(@client) }
  end
  
  # POST /api/v1/clients
  def create
    @client = Client.new(client_params)
    
    if @client.save
      render json: { client: client_json(@client) }, status: :created
    else
      render json: { errors: @client.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  # PATCH/PUT /api/v1/clients/1
  def update
    if @client.update(client_params)
      render json: { client: client_json(@client) }
    else
      render json: { errors: @client.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  # DELETE /api/v1/clients/1
  def destroy
    @client.destroy
    head :no_content
  end
  
  private
  
  def set_client
    @client = Client.find(params[:id])
  end
  
  def client_params
    params.require(:client).permit(:name, :email, :phone, :address)
  end
  
  def client_json(client)
    {
      id: client.id,
      name: client.name,
      email: client.email,
      phone: client.phone,
      address: client.address,
      created_at: client.created_at,
      updated_at: client.updated_at
    }
  end
end