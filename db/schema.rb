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

ActiveRecord::Schema[8.0].define(version: 2025_10_09_142545) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "access_needs", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "education_levels", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "entry_records", force: :cascade do |t|
    t.text "intervention_helped"
    t.text "intervention_not_helped"
    t.boolean "is_public"
    t.bigint "user_id", null: false
    t.bigint "access_need_id", null: false
    t.bigint "iep_goal_id", null: false
    t.bigint "education_level_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["access_need_id"], name: "index_entry_records_on_access_need_id"
    t.index ["education_level_id"], name: "index_entry_records_on_education_level_id"
    t.index ["iep_goal_id"], name: "index_entry_records_on_iep_goal_id"
    t.index ["user_id"], name: "index_entry_records_on_user_id"
  end

  create_table "ie_pgoals", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "name"
    t.string "institution"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "entry_records", "access_needs"
  add_foreign_key "entry_records", "education_levels"
  add_foreign_key "entry_records", "ie_pgoals", column: "iep_goal_id"
  add_foreign_key "entry_records", "users"
end
