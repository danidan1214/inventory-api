class CreateAlerts < ActiveRecord::Migration[7.1]
  def change
    create_table :alerts do |t|
      t.string :title, null: false
      t.text :message
      t.string :severity, null: false, default: "warning"
      t.references :product, foreign_key: true
      t.references :warehouse, foreign_key: true
      t.datetime :resolved_at
      t.timestamps
    end
    add_index :alerts, :severity
    add_index :alerts, :resolved_at
  end
end
