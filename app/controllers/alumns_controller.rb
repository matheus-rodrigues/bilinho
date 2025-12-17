class AlumnsController < ApplicationController
  before_action :set_alumn, only: %i[ show update destroy ]

  # GET /alumns
  def index
    @alumns = Alumn.all

    render json: @alumns
  end

  # GET /alumns/1
  def show
    render json: @alumn
  end

  # POST /alumns
  def create
    @alumn = Alumn.new(alumn_params)

    if @alumn.save
      render json: @alumn, status: :created, location: @alumn
    else
      render json: @alumn.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /alumns/1
  def update
    if @alumn.update(alumn_params)
      render json: @alumn
    else
      render json: @alumn.errors, status: :unprocessable_content
    end
  end

  # DELETE /alumns/1
  def destroy
    @alumn.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_alumn
      @alumn = Alumn.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def alumn_params
      params.expect(alumn: [ :name, :cpf, :birthday, :phone_number, :gender, :payment_method ])
    end
end
