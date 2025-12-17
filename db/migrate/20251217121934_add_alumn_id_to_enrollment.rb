class AddAlumnIdToEnrollment < ActiveRecord::Migration[8.0]
  def change
    add_column :enrollments, :alumn_id, :integer
  end
end
