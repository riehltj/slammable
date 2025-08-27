class CreateComponents < ActiveRecord::Migration[7.1]
  def change
    create_table :components, id: :uuid do |t|
      t.string :guid
      t.string :name
      t.string :image_url

      t.timestamps
    end
  end
end
