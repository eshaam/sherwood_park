class AddIdToDonations < ActiveRecord::Migration[7.2]
  def change
    add_column :donations, :payment_id, :string
  end
end
