class RemoveUniqueIndexFromEnrollmentsEi < ActiveRecord::Migration[8.0]
  def change
    remove_index :enrollments, :educational_institution_id
    add_index :enrollments, :educational_institution_id
  end
end
