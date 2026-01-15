class RemoveUniqueIndexFromPaymentsEnrollment < ActiveRecord::Migration[8.0]
  def change
    remove_index :payments, :enrollment_id
    add_index :payments, :enrollment_id
  end
end
