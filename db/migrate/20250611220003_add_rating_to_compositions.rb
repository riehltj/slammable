class AddRatingToCompositions < ActiveRecord::Migration[7.1]
  def change
    add_column :compositions, :rating, :integer, default: 1, null: false
  end
end
