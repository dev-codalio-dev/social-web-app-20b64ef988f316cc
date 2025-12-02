class CreateSocialPosts < ActiveRecord::Migration[7.2]
  def change
    create_table :social_posts do |t|
      t.text :content, null: false
      t.string :moderation_status, null: false, default: "pending"
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
