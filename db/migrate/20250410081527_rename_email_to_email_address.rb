class RenameEmailToEmailAddress < ActiveRecord::Migration[7.2]
  def change
    rename_column :donations, :email, :email_address

  end
end
