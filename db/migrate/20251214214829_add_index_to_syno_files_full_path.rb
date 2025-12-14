class AddIndexToSynoFilesFullPath < ActiveRecord::Migration[8.1]
  def change
    add_index :syno_files, :full_path, unique: true
  end
end
