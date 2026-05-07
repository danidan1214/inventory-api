class CreateActivityLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :activity_logs do |t|
      t.string :action, null: false
      t.references :user, null: false, foreign_key: true
      t.references :trackable, polymorphic: true
      t.text :metadata
      t.timestamps
    end
    add_index :activity_logs, :action
  end
end
