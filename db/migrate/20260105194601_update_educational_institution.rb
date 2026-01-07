class UpdateEducationalInstitution < ActiveRecord::Migration[8.0]
  def change
    change_column_null :educational_institutions, :cnpj, false
    change_column_null :educational_institutions, :institution_type, false

    add_index :educational_institutions, :cnpj, unique: true
  end
end
