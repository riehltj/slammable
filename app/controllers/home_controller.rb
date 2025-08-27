class HomeController < ApplicationController
def index
  @components = Component.all
  @starting_items = session[:starting_items] || []

  puts ">>> session: #{session[:starting_items]}"

  
  @compositions = Composition.all.sort_by do |comp|
    # Pass starting items (or related components) to calculate score
    comp.score_with_components(@starting_items)
  end.reverse # descending order
end

def add_component
  session[:starting_items] ||= []
  component_name = params[:name]
  session[:starting_items] << component_name

  @starting_items = session[:starting_items]

  @compositions = Composition.all.sort_by do |comp|
    comp.score_with_components(@starting_items)
  end.reverse

  respond_to do |format|
    format.turbo_stream { render :update_starting_items }
    format.html { redirect_to home_index_path }
  end
end


  def clear_components
    session[:starting_items] = []
    respond_to do |format|
      format.turbo_stream { render :clear_starting_items }
      format.html { redirect_to home_index_path }
    end
  end
end
