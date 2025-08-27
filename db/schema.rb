# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2025_06_11_220900) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "components", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "guid"
    t.string "name"
    t.string "image_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "composition_items", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.bigint "composition_id", null: false
    t.bigint "item_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "core"
    t.index ["composition_id"], name: "index_composition_items_on_composition_id"
    t.index ["item_id"], name: "index_composition_items_on_item_id"
  end

  create_table "compositions", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "rating", default: 1, null: false
  end

  create_table "items", force: :cascade do |t|
    t.string "name"
    t.string "image_url"
    t.string "guid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.uuid "component1_id"
    t.uuid "component2_id"
    t.index ["component1_id"], name: "index_items_on_component1_id"
    t.index ["component2_id"], name: "index_items_on_component2_id"
  end

  add_foreign_key "composition_items", "compositions"
  add_foreign_key "composition_items", "items"
  add_foreign_key "items", "components", column: "component1_id"
  add_foreign_key "items", "components", column: "component2_id"
end
