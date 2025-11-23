class CreateGoals < ActiveRecord::Migration[8.0]
  def change
    create_table :goals do |t|
      t.string :name
      t.decimal :target_amount, precision: 10, scale: 2
      t.decimal :current_amount, precision: 10, scale: 2
      t.date :deadline
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
