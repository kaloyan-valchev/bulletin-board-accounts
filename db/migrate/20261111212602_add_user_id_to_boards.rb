class AddUserIdToBoards < ActiveRecord::Migration[8.1]
  def change
    add_column :boards, :user_id, :integer
  end
end
