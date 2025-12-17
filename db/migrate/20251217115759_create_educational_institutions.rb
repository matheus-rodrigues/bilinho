class CreateEducationalInstitutions < ActiveRecord::Migration[8.0]
  def change
    create_table :educational_institutions do |t|
      t.string :name
      t.string :cnpj
      t.string :type

      t.timestamps
    end
  end
end
