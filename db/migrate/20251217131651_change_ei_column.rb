class ChangeEiColumn < ActiveRecord::Migration[8.0]
  def change
    rename_column :educational_institutions, :type, :institution_type
  end
end
