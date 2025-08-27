class Item < ApplicationRecord
  belongs_to :component1, class_name: 'Component', optional: true
  belongs_to :component2, class_name: 'Component', optional: true
  
  has_many :composition_items, dependent: :destroy
  has_many :compositions, through: :composition_items
end
