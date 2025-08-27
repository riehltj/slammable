
class Composition < ApplicationRecord
  has_many :composition_items, dependent: :destroy
  has_many :items, through: :composition_items

  def score_with_components(components)
    user_components = components.map{ |c| Component.find_by_name(c) }


    user_component_ids = user_components.map(&:id)

    composition_items.sum do |ci|
      item = ci.item
      puts ">>> item: #{item.name}"
      # If it has both core components 5 points otherwise 1
      if [item.component1_id, item.component2_id].all? { |id| user_component_ids.include?(id) }
        ci.core? ? 5 : 1
        # If it has one of the core components then 2 Points otherwise 1
      elsif [item.component1_id, item.component2_id].any? { |id| user_component_ids.include?(id) }
        ci.core? ? 2 : 1
      else
        0
      end
    end
  end
end