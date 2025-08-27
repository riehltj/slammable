# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
# #     MovieGenre.find_or_create_by!(name: genre_name)
# #   end


# # Find some items by name or ID

def find_item_by_name(name)
  Item.where("name ILIKE ?", "%#{name}%").first
end

def find_component_by_name(name)
  Component.where("name ILIKE ?", "%#{name}%").first
end

def safe_add_item(composition, name)
  item = find_item_by_name(name)
  composition.items << item if item && !composition.items.include?(item)
end



# ### S Tiers

# amp_annie = Composition.find_or_create_by(name: "Amp Annie")
# safe_add_item(amp_annie, "Blue Buff")
# safe_add_item(amp_annie, "Gunblade")
# safe_add_item(amp_annie, "Jeweled Gauntlet")
# safe_add_item(amp_annie, "Tooth")
# safe_add_item(amp_annie, "Void")
# amp_annie.update(rating: 6)

# exotech_zeri = Composition.find_or_create_by(name: "Exo Zeri")
# safe_add_item(amp_annie, "Rageblade")
# safe_add_item(amp_annie, "Kraken")
# exotech_zeri.update(rating: 6)


# ### A Tiers
# mf = Composition.find_or_create_by(name: "MF Dynamo")
# safe_add_item(mf, "Infinity")
# safe_add_item(mf, "Strikers")
# safe_add_item(mf, "Deathblade")
# safe_add_item(mf, "Blue Buff")
# safe_add_item(mf, "Rabadon's")
# safe_add_item(mf, "Gunblade")
# mf.update(rating: 4)

# # A Tiers
# mf = Composition.find_or_create_by(name: "MF Dynamo")
# safe_add_item(mf, "Infinity")
# safe_add_item(mf, "Strikers")
# safe_add_item(mf, "Deathblade")
# safe_add_item(mf, "Blue Buff")
# safe_add_item(mf, "Rabadon's")
# safe_add_item(mf, "Gunblade")
# mf.update(rating: 4)

# graves = Composition.find_or_create_by(name: "Golden Graves")
# safe_add_item(graves, "Sterak")
# safe_add_item(graves, "QSS")
# safe_add_item(graves, "Bloodthirster")
# graves.update!(rating: 4)


# # B Tiers
# vex = Composition.find_or_create_by(name: "Vexotech Vex")
# safe_add_item(vex, "Blue Buff")
# safe_add_item(vex, "Gunblade")
# vex.update!(rating: 3)


# # C Tiers
# kitty = Composition.find_or_create_by(name: "Kitty Kitty Boom Boom")
# safe_add_item(kitty, "Bloodthirster")
# safe_add_item(kitty, "Sterak")
# safe_add_item(kitty, "Titan's Resolve")
# kitty.update!(rating: 1) # C-Tier


attack_speed = Composition.find_or_create_by!(name: "Attack Speed")
safe_add_item(attack_speed, "Rageblade")
safe_add_item(attack_speed, "Kraken")
safe_add_item(attack_speed, "Gunblade")

ap_caster = Composition.find_or_create_by!(name: "AP Caster")
safe_add_item(ap_caster, "Blue Buff")
safe_add_item(ap_caster, "Jeweled Gauntlet")
safe_add_item(ap_caster, "Gunblade")

bruiser = Composition.find_or_create_by!(name: "Bruiser")
safe_add_item(bruiser, "Bloodthirster")
safe_add_item(bruiser, "Titan's Resolve")
safe_add_item(bruiser, "Quicksilver")
safe_add_item(bruiser, "Infinity Edge")

CompositionItem.update_all(core: true)


# Example user components
user_comps = [
  find_component_by_name("Tear"),
  find_component_by_name("Tear"),
  find_component_by_name("Bow")]

puts "User Components:"
puts user_comps&.map(&:name).join(", ")

# Score each composition
[attack_speed, ap_caster, bruiser].each do |comp|
  score = comp.score_with_components(user_comps)
  puts "\n #{comp.name} Score: #{score}"
end
