class RemoveUniqueIndexFromEnrollmentsStudent < ActiveRecord::Migration[8.0]
  def change
    remove_index :enrollments, :student_id
    add_index :enrollments, :student_id
  end
end
