class CreateClients < ActiveRecord::Migration[7.0]
  def change
    create_table :clients do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :phone
      t.text :address
      t.timestamps
    end
    
    add_index :clients, :email, unique: true
    add_index :clients, :name
  end
end