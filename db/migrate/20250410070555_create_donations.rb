class CreateDonations < ActiveRecord::Migration[7.2]
  def change
    create_table :donations do |t|
      t.string :name
      t.string :email
      t.decimal :amount
      t.string :status

      t.timestamps
    end
  end
end
