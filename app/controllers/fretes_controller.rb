class FretesController < ApplicationController
  before_action :set_frete, only: %i[ show edit update destroy ]
  before_action :authenticate_user!

  # GET /fretes or /fretes.json
  def index
    @fretes = Frete.all
  end

  # GET /fretes/1 or /fretes/1.json
  def show
  end

  # GET /fretes/new
  def new
    @frete = Frete.new
  end

  # GET /fretes/1/edit
  def edit
  end

  # POST /fretes or /fretes.json
  def create
    @frete = Frete.new(frete_params)

    respond_to do |format|
      if @frete.save
        format.html { redirect_to @frete, notice: "Frete was successfully created." }
        format.json { render :show, status: :created, location: @frete }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @frete.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /fretes/1 or /fretes/1.json
  def update
    respond_to do |format|
      if @frete.update(frete_params)
        format.html { redirect_to @frete, notice: "Frete was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @frete }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @frete.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /fretes/1 or /fretes/1.json
  def destroy
    @frete.destroy!

    respond_to do |format|
      format.html { redirect_to fretes_path, notice: "Frete was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_frete
      @frete = Frete.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def frete_params
      params.expect(frete: [ :destino, :peso, :transportadora, :status ])
    end
end
