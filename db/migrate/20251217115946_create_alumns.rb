class CreateAlumns < ActiveRecord::Migration[8.0]
  def change
    create_table :alumns do |t|
      t.string :name
      t.string :cpf
      t.date :birthday
      t.string :phone_number
      t.string :gender
      t.string :payment_method

      t.timestamps
    end
  end
end
