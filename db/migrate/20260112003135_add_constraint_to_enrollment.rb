class AddConstraintToEnrollment < ActiveRecord::Migration[8.0]
  def change
    add_check_constraint :enrollments, "total_value > 0", name: "total_value_greater_than_0"
    add_check_constraint :enrollments, "max_payments >= 1", name: "max_payments_integer_positive"
    add_check_constraint :enrollments, "due_day >=1 and due_day <= 31", name: "valid_day"

    change_column_null :enrollments, :total_value, false
    change_column_null :enrollments, :max_payments, false
    change_column_null :enrollments, :due_day, false
    change_column_null :enrollments, :course, false

  end
end
