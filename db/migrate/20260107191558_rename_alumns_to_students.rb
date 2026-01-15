class RenameAlumnsToStudents < ActiveRecord::Migration[8.0]
  def change
    rename_table :alumns, :students
  end
end
