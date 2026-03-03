class CreateProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :products do |t|
      t.string :sku, null: false
      t.string :name, null: false
      t.text :description
      t.decimal :unit_price, precision: 10, scale: 2, null: false
      t.integer :low_stock_threshold, null: false, default: 10
      t.references :category, foreign_key: true
      t.references :supplier, foreign_key: true
      t.timestamps
    end
    add_index :products, :sku, unique: true
    add_index :products, :name
  end
end
