class CreateSocialComments < ActiveRecord::Migration[7.2]
  def change
    create_table :social_comments do |t|
      t.text :content, null: false
      t.references :user, null: false, foreign_key: true
      t.references :social_post, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
