class UpdateEIname < ActiveRecord::Migration[8.0]
  def change
    change_column_null :educational_institutions, :name, false
  end
end
