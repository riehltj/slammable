class AddCoreToCompositionItems < ActiveRecord::Migration[7.1]
  def change
    add_column :composition_items, :core, :boolean
  end
end
