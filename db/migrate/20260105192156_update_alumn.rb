class UpdateAlumn < ActiveRecord::Migration[8.0]
  def change
    change_column_null :alumns, :cpf, false
    change_column_null :alumns, :phone_number, false
    change_column_null :alumns, :gender, false
    change_column_null :alumns, :payment_method, false

    add_index :alumns, :cpf, unique: true
    add_index :alumns, :phone_number, unique: true
  end
end
