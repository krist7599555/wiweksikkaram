class DekdPost
  def self.all
    Rails.public_path.join("dekd", "output.json")
      .then { |path| File.read(path) }
      .then { |json| JSON.parse(json) }
  end

  def self.find(id)
    all.find { |post| post["chapter"] == id.to_i }
  end
end
