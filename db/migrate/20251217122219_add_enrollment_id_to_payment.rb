class AddEnrollmentIdToPayment < ActiveRecord::Migration[8.0]
  def change
    add_column :payments, :enrollment_id, :integer
  end
end
