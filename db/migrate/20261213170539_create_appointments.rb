class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.references :client, null: false, foreign_key: true
      t.references :stylist, null: false, foreign_key: true
      t.references :service, null: false, foreign_key: true
      t.datetime :starts_at
      t.integer :status
      t.text :notes

      t.timestamps
    end
  end
end
