# use like `rails c`
# SynoFile.first.dump_fixture
# SynoFile.last.dump_fixture

class ActiveRecord::Base
  def dump_fixture
    fixture_file = Rails.root.join("test/fixtures/#{self.class.table_name}.yml").to_s
    # Ensure the directory exists
    FileUtils.mkdir_p(File.dirname(fixture_file)) unless File.exist?(File.dirname(fixture_file))

    File.open(fixture_file, "a+") do |f|
      f.puts({"#{self.class.table_name.singularize}_#{id}" => attributes}.to_yaml.sub(/---\s?/, "\n"))
    end
  end
end
