class CreateEnrollments < ActiveRecord::Migration[8.0]
  def change
    create_table :enrollments do |t|
      t.decimal :total_value
      t.integer :max_payments
      t.integer :due_day
      t.text :course

      t.timestamps
    end
  end
end
