class ChangePublishedToPublishedOnPosts < ActiveRecord::Migration[8.0]
  def up
    add_column :posts, :published_at, :datetime
    execute <<-SQL
      UPDATE posts
      SET published_at = updated_at
      WHERE published = TRUE
    SQL
    remove_column :posts, :published
    add_index :posts, :published_at
  end

  def down
    add_column :posts, :published, :boolean, default: false
    execute <<-SQL
      UPDATE posts
      SET published = (published_at IS NOT NULL AND published_at <= CURRENT_TIMESTAMP)
    SQL
    remove_column :posts, :published_at
  end
end
