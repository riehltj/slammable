class CreateCompositionItems < ActiveRecord::Migration[7.1]
  def change
    create_table :composition_items, id: :uuid do |t|
      t.references :composition, null: false, foreign_key: true
      t.references :item, null: false, foreign_key: true

      t.timestamps
    end
  end
end
