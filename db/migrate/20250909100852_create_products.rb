class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.float :price, null: false, default: 0.00
      t.integer :quantity, null: false, default: 100

      t.timestamps
    end
  end
end
