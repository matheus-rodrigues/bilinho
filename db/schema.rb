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

ActiveRecord::Schema[8.0].define(version: 2026_01_15_003934) do
  create_table "educational_institutions", force: :cascade do |t|
    t.string "name", null: false
    t.string "cnpj", null: false
    t.string "institution_type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cnpj"], name: "index_educational_institutions_on_cnpj", unique: true
  end

  create_table "enrollments", force: :cascade do |t|
    t.decimal "total_value", null: false
    t.integer "max_payments", null: false
    t.integer "due_day", null: false
    t.text "course", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "educational_institution_id"
    t.integer "student_id"
    t.index ["educational_institution_id"], name: "index_enrollments_on_educational_institution_id"
    t.index ["student_id"], name: "index_enrollments_on_student_id"
    t.check_constraint "due_day >=1 and due_day <= 31", name: "valid_day"
    t.check_constraint "max_payments >= 1", name: "max_payments_integer_positive"
    t.check_constraint "total_value > 0", name: "total_value_greater_than_0"
  end

  create_table "payments", force: :cascade do |t|
    t.decimal "value", null: false
    t.date "due_date", null: false
    t.string "status", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "enrollment_id", null: false
    t.index ["enrollment_id"], name: "index_payments_on_enrollment_id"
  end

  create_table "students", force: :cascade do |t|
    t.string "name", null: false
    t.string "cpf", null: false
    t.date "birthday"
    t.string "phone_number", null: false
    t.string "gender", null: false
    t.string "payment_method", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cpf"], name: "index_students_on_cpf", unique: true
    t.index ["phone_number"], name: "index_students_on_phone_number", unique: true
  end
end
