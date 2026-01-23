class RemoveOldAuthFieldsFromUsers < ActiveRecord::Migration[8.1]
  def change
    remove_column :users, :password_digest, :string
    remove_column :users, :remember_token, :string
  end
end
