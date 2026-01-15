class AddEducationalInstitutionIdToEnrollments < ActiveRecord::Migration[8.0]
  def change
    add_index :enrollments, :educational_institution_id, unique: true
  end
end
