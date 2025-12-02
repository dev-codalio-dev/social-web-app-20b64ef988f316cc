class CreateAdminModerationLogs < ActiveRecord::Migration[7.2]
  def change
    create_table :admin_moderation_logs do |t|
      t.string :action, null: false
      t.text :reason
      t.references :admin_user, null: false, foreign_key: { to_table: :users }
      t.references :social_post, null: true, foreign_key: true
      t.references :social_comment, null: true, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
