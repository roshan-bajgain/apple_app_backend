class Api::V1::MenuItemsController < ApplicationController
  include CurrentUserConcern
  before_action :require_login, only: %i[ create update destroy ]
  before_action :require_admin, only: %i[ create update destroy ]
  before_action :set_menu_item, only: %i[ show edit update destroy ]

  # GET /menu_items or /menu_items.json
  def index
    @menu_items = MenuItem.all
    render json: @menu_items.as_json(methods: :image)
  end

  # GET /menu_items/1 or /menu_items/1.json
  def show
    @menu_item = MenuItem.find(params[:id])
    render json: @menu_item.as_json(methods: :image)
  end

  # GET /menu_items/new
  def new
    @menu_item = MenuItem.new
  end

  # GET /menu_items/1/edit
  def edit
  end

  # POST /menu_items or /menu_items.json
  def create
    @menu_item = MenuItem.new(
      name: params[:name],
      image: params[:image],
      price: params[:price],
      description: params[:description],
    )

    respond_to do |format|
      if @menu_item.save
        # format.html { redirect_to menu_item_url(@menu_item), notice: "Menu item was successfully created." }
        format.json { render json: @menu_item, status: :created }
      else
        # format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @menu_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /menu_items/1 or /menu_items/1.json
  def update
    respond_to do |format|
      if @menu_item.update(menu_item_params)
        # format.html { redirect_to menu_item_url(@menu_item), notice: "Menu item was successfully updated." }
        format.json { render :show, status: :ok, location: @menu_item }
      else
        # format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @menu_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /menu_items/1 or /menu_items/1.json
  def destroy
    @menu_item.destroy!

    respond_to do |format|
      # format.html { redirect_to menu_items_url, notice: "Menu item was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_menu_item
      @menu_item = MenuItem.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def menu_item_params
      params.require(:menu_item).permit(:name, :price, :description, :image)
    end
end
