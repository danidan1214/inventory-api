class CreateStockMovements < ActiveRecord::Migration[7.1]
  def change
    create_table :stock_movements do |t|
      t.references :product, null: false, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :quantity, null: false
      t.string :movement_type, null: false
      t.string :reference
      t.text :notes
      t.timestamps
    end
    add_index :stock_movements, :movement_type
    add_index :stock_movements, :created_at
  end
end
