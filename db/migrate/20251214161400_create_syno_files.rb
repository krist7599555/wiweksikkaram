class CreateSynoFiles < ActiveRecord::Migration[8.1]
  def change
    create_table :syno_files, if_not_exists: true do |t|
      t.string :syno_id
      t.date :date
      t.string :title
      t.string :deprecated_id
      t.string :detail
      t.string :full_path
      t.string :location
      t.integer :size_byte, limit: 8
      t.string :schedule_time
      t.timestamps
    end
    add_index :syno_files, :syno_id
  end
end
