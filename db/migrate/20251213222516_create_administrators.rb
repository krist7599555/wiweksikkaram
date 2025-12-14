class CreateAdministrators < ActiveRecord::Migration[8.1]
  def change
    create_table :administrators, if_not_exists: true do |t|
      t.string :email
      t.string :password_digest
      t.string :first_name
      t.string :last_name
      t.string :remember_token
      t.datetime :remember_token_expires_at

      t.timestamps
    end
  end
end
