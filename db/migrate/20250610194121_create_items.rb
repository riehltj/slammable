class CreateItems < ActiveRecord::Migration[7.1]
  def change
    create_table :items, id: :uuid do |t|
      t.string :name
      t.string :image_url
      t.string :guid

      t.timestamps
    end
  end
end
