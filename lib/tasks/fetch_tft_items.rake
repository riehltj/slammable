# lib/tasks/fetch_tft_items.rake
namespace :tft do
  desc 'Fetch TFT item names, IDs, and images'
  task fetch_items: :environment do
    require 'net/http'
    require 'json'
    require 'uri'

    url = URI('https://raw.communitydragon.org/latest/plugins/rcp-be-lol-game-data/global/default/v1/tftitems.json')
    response = Net::HTTP.get(url)
    items = JSON.parse(response)
    base_url = 'https://raw.communitydragon.org/latest/plugins/rcp-be-lol-game-data/global/default/'

    puts "Fetched #{items.size} items."

    COMPONENT_ITEM_NAME_IDS = %w[
      TFT_Item_BFSword
      TFT_Item_ChainVest
      TFT_Item_GiantsBelt
      TFT_Item_NeedlesslyLargeRod
      TFT_Item_NegatronCloak
      TFT_Item_RecurveBow
      TFT_Item_SparringGloves
      TFT_Item_TearOfTheGoddess
    ]

    items.each do |item|
      name_id = item['nameId'].to_s
      next unless name_id.include?('TFT_Item_')

      guid = item['guid']
      name = item['name']

      relative_path = item['squareIconPath']
      clean_path = relative_path.sub(%r{^/lol-game-data/assets/}, '').downcase
      image_url = base_url + clean_path

      if COMPONENT_ITEM_NAME_IDS.include?(name_id)
        Component.find_or_create_by!(guid: guid) do |c|
          puts ">>> #{c.persisted? ? 'Updating' : 'Creating'} component: #{name} (#{guid})"
          c.name = name
          c.image_url = image_url
        end
      else
        Item.find_or_create_by!(guid: guid) do |i|
          puts ">>> #{i.persisted? ? 'Updating' : 'Creating'} component: #{name} (#{guid})"
          i.name = name
          i.image_url = image_url
        end
      end
    end
  end
end
