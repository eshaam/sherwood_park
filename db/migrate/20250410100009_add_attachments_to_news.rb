class AddAttachmentsToNews < ActiveRecord::Migration[7.2]
  def change
    add_column :news, :image, :string
    add_column :news, :document, :string
  end
end
