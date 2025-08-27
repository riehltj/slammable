class CompositionItem < ApplicationRecord
  belongs_to :composition
  belongs_to :item

  scope :core, -> { where(core: true) }
  scope :non_core, -> { where(core: false) }
end
