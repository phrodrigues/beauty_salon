class CreateClients < ActiveRecord::Migration[8.1]
  def change
    create_table :clients do |t|
      t.string :name, null: false
      t.string :email_address, null: false
      t.string :password_digest, null: false
      t.string :phone, null: false
      t.text :notes

      t.timestamps
    end
    add_index :clients, :email_address, unique: true
  end
end
