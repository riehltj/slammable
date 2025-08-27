class CompositionsController < ApplicationController
  def index
    @compositions = Composition.includes(composition_items: :item).all
    @all_items = Item.includes(:component1, :component2).all
  end

  def update
    @composition = Composition.find(params[:id])
    @composition.update!(composition_params)
  end

  private

  def composition_params
    params.require(:composition).permit(:name, :rating)
  end
end
