class CreateWarehouses < ActiveRecord::Migration[7.1]
  def change
    create_table :warehouses do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.string :city
      t.string :country
      t.timestamps
    end
    add_index :warehouses, :code, unique: true
  end
end
