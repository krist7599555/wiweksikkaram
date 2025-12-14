class SynoFilesSizeByteFullPathNotNull < ActiveRecord::Migration[8.1]
  def up
    SynoFile.where(size_byte: nil).delete_all
    SynoFile.where(full_path: nil).delete_all

    change_column_null :syno_files, :size_byte, false
    change_column_null :syno_files, :full_path, false
  end

  def down
    change_column_null :syno_files, :full_path, true
  end
end
