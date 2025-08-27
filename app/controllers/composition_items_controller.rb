class CompositionItemsController < ApplicationController
  before_action :set_composition

  def create
    item = Item.find(params[:item_id])
    ci = @composition.composition_items.find_or_initialize_by(item: item)
    ci.core = false unless ci.persisted?
    ci.save!
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to compositions_path }
    end
  end

  def update
    ci = @composition.composition_items.find(params[:id])
    ci.update!(core: params[:core])
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to compositions_path }
    end
  end

  def destroy
    ci = @composition.composition_items.find(params[:id])
    ci.destroy
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to compositions_path }
    end
  end

  private

  def set_composition
    @composition = Composition.find(params[:composition_id])
  end
end
