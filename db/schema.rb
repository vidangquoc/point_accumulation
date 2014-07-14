# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20140714041304) do

  create_table "additions", force: true do |t|
    t.integer  "user_id"
    t.float    "money_amount"
    t.float    "card_factor"
    t.integer  "added_points"
    t.datetime "created_at"
  end

  create_table "card_types", force: true do |t|
    t.string "key"
    t.string "name"
    t.float  "factor"
  end

  create_table "substractions", force: true do |t|
    t.integer  "user_id"
    t.integer  "substracted_points"
    t.string   "reason"
    t.datetime "created_at"
  end

  create_table "users", force: true do |t|
    t.string   "full_name"
    t.string   "card_code"
    t.string   "account_id"
    t.integer  "total_points",  default: 0
    t.float    "total_money",   default: 0.0
    t.string   "card_type_key"
    t.datetime "created_at"
  end

end
