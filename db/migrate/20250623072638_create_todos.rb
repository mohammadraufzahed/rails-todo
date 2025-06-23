class CreateTodos < ActiveRecord::Migration[8.0]
  def change
    create_table :todos do |t|
      t.string :title, null: false
      t.string :description
      t.integer :status

      t.references :user
      t.timestamps
    end
  end
end
