class AddComponentsToItems < ActiveRecord::Migration[7.1]
  def change
    add_reference :items, :component1, foreign_key: { to_table: :components }, type: :uuid
    add_reference :items, :component2, foreign_key: { to_table: :components }, type: :uuid
  end
end
