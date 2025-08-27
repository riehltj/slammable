# app/controllers/items_controller.rb
class ItemsController < ApplicationController
  before_action :set_item, only: [:show, :edit, :update, :destroy]

  def index
    @items = Item.includes(:component1, :component2).all
    @components = Component.all
  end

  def show; end

  def new
  end

  def edit
  end

  def create

  end

  def update
    @item.update!(item_params)
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to items_path, notice: "Updated!" }
    end
  end

  def destroy
    @item.destroy
    redirect_to items_url, notice: 'Item was successfully destroyed.'
  end

  private

  def set_item
    @item = Item.find(params[:id])
  end

  def item_params
    params.require(:item).permit(:name, :image_url, :guid, :component1_id, :component2_id)
  end
end
