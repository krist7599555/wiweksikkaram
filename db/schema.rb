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

ActiveRecord::Schema[8.1].define(version: 2025_12_14_215631) do
  create_table "administrators", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "first_name"
    t.string "last_name"
    t.string "password_digest"
    t.string "remember_token"
    t.datetime "remember_token_expires_at"
    t.datetime "updated_at", null: false
  end

  create_table "syno_files", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.string "deprecated_id"
    t.string "detail"
    t.string "full_path", null: false
    t.string "location"
    t.string "schedule_time"
    t.integer "size_byte", limit: 8, null: false
    t.string "syno_id"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["full_path"], name: "index_syno_files_on_full_path", unique: true
    t.index ["syno_id"], name: "index_syno_files_on_syno_id"
  end
end
