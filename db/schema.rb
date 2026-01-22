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

ActiveRecord::Schema[8.1].define(version: 2026_01_11_194114) do
  create_table "bookings", id: :integer, charset: "utf8mb4", collation: "utf8mb4_unicode_ci", force: :cascade do |t|
    t.datetime "created_at", precision: nil, default: -> { "current_timestamp()" }, null: false
    t.integer "screening_id", null: false
    t.string "seat_number", limit: 20, null: false
    t.column "status", "enum('paid','booked','cancelled','returned')", default: "paid", null: false
    t.integer "user_id", null: false
    t.index ["screening_id"], name: "screening_id"
    t.index ["user_id"], name: "user_id"
  end

  create_table "halls", id: :integer, charset: "utf8mb4", collation: "utf8mb4_unicode_ci", force: :cascade do |t|
    t.datetime "created_at", precision: nil, default: -> { "current_timestamp()" }
    t.text "layout_data", size: :long
    t.string "name", null: false
    t.integer "seats", default: 0, null: false
    t.index ["name"], name: "name"
  end

  create_table "movies", id: :integer, charset: "utf8mb4", collation: "utf8mb4_unicode_ci", force: :cascade do |t|
    t.datetime "created_at", precision: nil, default: -> { "current_timestamp()" }, null: false
    t.text "description"
    t.integer "duration", null: false
    t.date "end_date"
    t.string "image_url", limit: 500
    t.date "release_date"
    t.string "title", null: false
    t.string "youtube_link"
    t.index ["title"], name: "title"
  end

  create_table "pricing_rules", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "days_before"
    t.decimal "price_base", precision: 10
    t.datetime "updated_at", null: false
  end

  create_table "screenings", id: :integer, charset: "utf8mb4", collation: "utf8mb4_unicode_ci", force: :cascade do |t|
    t.boolean "cancelled", default: false, null: false
    t.datetime "created_at", precision: nil, default: -> { "current_timestamp()" }, null: false
    t.date "date", null: false
    t.integer "hall_id", null: false
    t.integer "movie_id", null: false
    t.time "time", null: false
    t.index ["date"], name: "date"
    t.index ["hall_id"], name: "hall_id"
    t.index ["movie_id"], name: "movie_id"
  end

  create_table "users", id: :integer, charset: "utf8mb4", collation: "utf8mb4_unicode_ci", force: :cascade do |t|
    t.datetime "created_at", precision: nil, default: -> { "current_timestamp()" }, null: false
    t.string "email", null: false
    t.string "name", null: false
    t.string "password_digest", null: false
    t.string "reset_token"
    t.datetime "reset_token_expires", precision: nil
    t.column "role", "enum('user','employee','admin')", default: "user", null: false
    t.index ["email"], name: "email", unique: true
    t.index ["role"], name: "role"
  end

  add_foreign_key "screenings", "halls", name: "fk_screening_hall", on_delete: :cascade
  add_foreign_key "screenings", "movies", name: "fk_screening_movie", on_delete: :cascade
end
