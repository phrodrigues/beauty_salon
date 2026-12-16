class CreateStylists < ActiveRecord::Migration[8.1]
  def change
    create_table :stylists do |t|
      t.string :name, null: false
      t.string :email_address, null: false
      t.string :password_digest, null: false
      t.string :specialty
      t.boolean :active, default: true

      t.timestamps
    end
    add_index :stylists, :email_address, unique: true
  end
end
