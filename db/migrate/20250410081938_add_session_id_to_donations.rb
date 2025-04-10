class AddSessionIdToDonations < ActiveRecord::Migration[7.2]
  def change
    add_column :donations, :session_id, :string
    remove_column :donations, :status
    remove_column :donations, :payment_id
  end
end
