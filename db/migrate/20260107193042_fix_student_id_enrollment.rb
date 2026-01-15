class FixStudentIdEnrollment < ActiveRecord::Migration[8.0]
  def change
    remove_column :enrollments, :alumn_id

    add_column :enrollments, :student_id, :integer
    add_index :enrollments, :student_id, unique: true

  end
end
