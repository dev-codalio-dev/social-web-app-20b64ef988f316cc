class CreateSocialLikes < ActiveRecord::Migration[7.2]
  def change
    create_table :social_likes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :social_post, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
