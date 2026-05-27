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

ActiveRecord::Schema[8.1].define(version: 2026_05_07_100001) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pg_trgm"

  create_table "activities", force: :cascade do |t|
    t.string "activity_type", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.bigint "prospect_id", null: false
    t.datetime "scheduled_at"
    t.datetime "updated_at", null: false
    t.index ["prospect_id", "created_at"], name: "index_activities_on_prospect_id_and_created_at"
    t.index ["prospect_id"], name: "index_activities_on_prospect_id"
  end

  create_table "pipeline_stages", force: :cascade do |t|
    t.string "color", default: "#6366f1", null: false
    t.datetime "created_at", null: false
    t.boolean "is_final", default: false, null: false
    t.string "name", null: false
    t.integer "position", null: false
    t.datetime "updated_at", null: false
    t.index ["position"], name: "index_pipeline_stages_on_position"
  end

  create_table "prospects", force: :cascade do |t|
    t.string "address"
    t.string "business_name", null: false
    t.string "category"
    t.string "city"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "facebook_url"
    t.datetime "found_at"
    t.string "google_maps_place_id"
    t.string "google_maps_url"
    t.string "instagram_url"
    t.string "linkedin_url"
    t.text "notes"
    t.string "phone"
    t.bigint "pipeline_stage_id", null: false
    t.decimal "rating", precision: 3, scale: 1
    t.integer "review_count", default: 0
    t.bigint "scan_job_id"
    t.string "source", default: "google_maps"
    t.datetime "updated_at", null: false
    t.string "website_url"
    t.index ["city"], name: "index_prospects_on_city"
    t.index ["found_at"], name: "index_prospects_on_found_at"
    t.index ["google_maps_place_id"], name: "index_prospects_on_google_maps_place_id", unique: true, where: "(google_maps_place_id IS NOT NULL)"
    t.index ["pipeline_stage_id"], name: "index_prospects_on_pipeline_stage_id"
    t.index ["scan_job_id"], name: "index_prospects_on_scan_job_id"
  end

  create_table "scan_jobs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "error_message"
    t.datetime "finished_at"
    t.integer "prospects_found", default: 0
    t.integer "prospects_new", default: 0
    t.bigint "search_config_id", null: false
    t.datetime "started_at"
    t.string "status", default: "pending", null: false
    t.string "trigger", default: "manual", null: false
    t.datetime "updated_at", null: false
    t.index ["search_config_id"], name: "index_scan_jobs_on_search_config_id"
    t.index ["status"], name: "index_scan_jobs_on_status"
  end

  create_table "search_configs", force: :cascade do |t|
    t.boolean "auto_scan_enabled", default: false, null: false
    t.integer "auto_scan_interval_hours", default: 24, null: false
    t.string "categories", default: [], array: true
    t.string "city", default: "Ciudad de México", null: false
    t.string "country", default: "MX", null: false
    t.datetime "created_at", null: false
    t.integer "max_prospects_per_scan", default: 100, null: false
    t.integer "radius_km", default: 25, null: false
    t.string "state", default: ""
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  create_table "web_audits", force: :cascade do |t|
    t.integer "accessibility_score"
    t.jsonb "ai_analysis", default: {}
    t.datetime "audited_at"
    t.datetime "created_at", null: false
    t.integer "h1_count"
    t.boolean "has_h1"
    t.boolean "has_meta_description"
    t.boolean "has_meta_title"
    t.boolean "has_ssl"
    t.boolean "is_mobile_friendly"
    t.jsonb "issues", default: {}
    t.decimal "load_time_seconds", precision: 6, scale: 3
    t.integer "performance_score"
    t.bigint "prospect_id", null: false
    t.jsonb "raw_pagespeed_data", default: {}
    t.integer "seo_score"
    t.datetime "updated_at", null: false
    t.index ["prospect_id"], name: "index_web_audits_on_prospect_id", unique: true
    t.index ["seo_score"], name: "index_web_audits_on_seo_score"
  end

  add_foreign_key "activities", "prospects"
  add_foreign_key "prospects", "pipeline_stages"
  add_foreign_key "prospects", "scan_jobs"
  add_foreign_key "scan_jobs", "search_configs"
  add_foreign_key "web_audits", "prospects"
end
