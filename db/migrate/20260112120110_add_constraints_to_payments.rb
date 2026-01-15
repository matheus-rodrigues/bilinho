class AddConstraintsToPayments < ActiveRecord::Migration[8.0]
  def change

    change_column_null :payments, :value, false
    change_column_null :payments, :due_date, false
    change_column_null :payments, :status, false
    change_column_null :payments, :enrollment_id, false

    add_index :payments, :enrollment_id, unique: true
  end
end
