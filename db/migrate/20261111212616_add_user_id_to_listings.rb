class AddUserIdToListings < ActiveRecord::Migration[8.1]
  def change
    add_column :listings, :user_id, :integer
  end
end
