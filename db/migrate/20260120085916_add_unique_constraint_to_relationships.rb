class AddUniqueConstraintToRelationships < ActiveRecord::Migration[8.1]
  def change
    add_index :relationships, [ :follower_id, :followed_id ], unique: true
  end
end
