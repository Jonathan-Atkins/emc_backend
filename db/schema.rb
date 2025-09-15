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

ActiveRecord::Schema[7.2].define(version: 2025_09_15_230135) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "_prisma_migrations", id: :string, force: :cascade do |t|
    t.string "checksum"
    t.datetime "finished_at"
    t.string "migration_name"
    t.text "logs"
    t.datetime "rolled_back_at"
    t.datetime "started_at"
    t.integer "applied_steps_count"
  end

  create_table "accounts", id: :text, force: :cascade do |t|
    t.text "user_id"
    t.text "type"
    t.text "provider"
    t.text "provider_account_id"
    t.text "refresh_token"
    t.text "access_token"
    t.integer "expires_at"
    t.text "token_type"
    t.text "scope"
    t.text "id_token"
    t.text "session_state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["provider", "provider_account_id"], name: "index_accounts_on_provider_and_provider_account_id"
  end

  create_table "blacklisted_companies", force: :cascade do |t|
    t.string "name", null: false
    t.string "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "lower((name)::text)", name: "index_blacklisted_companies_on_lower_name", unique: true
  end

  create_table "blogs", id: :serial, force: :cascade do |t|
    t.text "title"
    t.text "meta_title"
    t.text "meta_description"
    t.text "url_key"
    t.text "content"
    t.datetime "date_posted"
  end

  create_table "freebie_people", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "phone_number"
    t.string "email", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "lower((email)::text)", name: "index_freebie_people_on_lower_email", unique: true
  end

  create_table "imported_jobs", id: :serial, force: :cascade do |t|
    t.bigint "job_id"
    t.datetime "created_at"
    t.text "connection_name"
    t.text "job_title"
  end

  create_table "job_dispositions", id: :text, force: :cascade do |t|
    t.text "user_id"
    t.text "job_title"
    t.text "company"
    t.text "status"
    t.datetime "updated_at"
    t.datetime "created_at"
    t.text "job_id"
    t.boolean "is_favorited"
  end

  create_table "networking_dispositions", id: :text, force: :cascade do |t|
    t.text "user_id"
    t.text "connection_name"
    t.text "job_title"
    t.text "company"
    t.text "status"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.text "image_src"
    t.text "profile_url"
    t.boolean "is_favorited"
  end

  create_table "resume_dispositions", id: :text, force: :cascade do |t|
    t.text "user_id"
    t.text "title"
    t.text "status"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "resume_uploads", id: :text, force: :cascade do |t|
    t.text "user_id"
    t.text "url"
    t.datetime "uploaded_at"
  end

  create_table "sessions", id: :text, force: :cascade do |t|
    t.text "session_token"
    t.text "user_id"
    t.datetime "expires"
    t.index ["session_token"], name: "index_sessions_on_session_token", unique: true
  end

  create_table "users", id: :text, force: :cascade do |t|
    t.text "username"
    t.text "email"
    t.text "password"
    t.boolean "has_completed_onboarding"
    t.text "job_titles", default: [], array: true
    t.jsonb "onboarding_data"
    t.datetime "onboarding_completed_at"
    t.text "first_name"
    t.text "last_name"
    t.text "linkedin_url"
    t.text "phone"
    t.text "preferred_name"
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  create_table "verification_tokens", id: false, force: :cascade do |t|
    t.text "identifier"
    t.text "token"
    t.datetime "expires"
    t.index ["identifier", "token"], name: "index_verification_tokens_on_identifier_and_token", unique: true
  end
end
