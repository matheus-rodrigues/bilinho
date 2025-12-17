class AddEducationalInstitutionIdToEnrollment < ActiveRecord::Migration[8.0]
  def change
    add_column :enrollments, :educational_institution_id, :integer
  end
end
