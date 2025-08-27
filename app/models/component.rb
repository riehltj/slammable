# app/models/component.rb
class Component < ApplicationRecord
  has_many :items_as_component1, class_name: 'Item', foreign_key: :component1_id
  has_many :items_as_component2, class_name: 'Item', foreign_key: :component2_id
end