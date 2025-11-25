require 'net/http'
require 'open-uri'
require 'fileutils'
require 'uri'
require 'json'
require 'nokogiri'

# --- Configuration ---
BASE_URL = "https://writer.dek-d.com/dekdee/writer/viewlongc.php?id=2485901&chapter="
START_CHAPTER = 1
END_CHAPTER = 343
DOWNLOAD_DIR = File.join(__dir__, "chapter")
OUTPUT_FILE = File.join(__dir__, "output.json")

# --- Setup ---
FileUtils.mkdir_p(DOWNLOAD_DIR) unless Dir.exist?(DOWNLOAD_DIR)

results = []

puts "Starting process for chapters #{START_CHAPTER} to #{END_CHAPTER}..."

(START_CHAPTER..END_CHAPTER).each do |chapter_number|
  filename = File.join(DOWNLOAD_DIR, "#{chapter_number}.html")
  url = "#{BASE_URL}#{chapter_number}"

  # --- Download Phase ---
  unless File.exist?(filename) && !File.zero?(filename)
    puts "⬇️ Chapter #{chapter_number}: Downloading from #{url}"
    begin
      html_content = URI.open(url).read
      if html_content && html_content.length > 100
        File.write(filename, html_content)
        puts "   -> Saved."
      else
        puts "   ⚠️ Content too short. Skipping."
        next
      end
    rescue => e
      puts "   ❌ Error downloading: #{e.message}"
      next
    end
    sleep 0.5 # Be polite
  end

  # --- Parse Phase ---
  begin
    content = File.read(filename)
    doc = Nokogiri::HTML(content)

    chapter_data = {
      chapter: chapter_number,
      url: url,
      book: doc.at_css(".chapter-box-wrapper .novel-name")&.text&.strip,
      title: doc.at_css(".chapter-box-wrapper .chaptername")&.text&.strip,
      date: doc.at_css(".chapter-box-wrapper .chapter-metainfo-wrapper")&.text&.strip,
      content: doc.css("#story-content p").map { |p|
        ("<p>" + (p&.text || "") + "</p>")
          .gsub("&ZeroWidthSpace;", "")
          .tr("๰๪๵๲๯๭๳๮๥๦๨๹๸๴๷๫๱๬๶", "ฌฆฑฏซฉฏชกขคตดฐณงญจฒ")
      }.join
    }
    
    results << chapter_data
    # puts "   ✅ Parsed."
  rescue => e
    puts "   ❌ Error parsing Chapter #{chapter_number}: #{e.message}"
  end
end

# --- Output ---
File.write(OUTPUT_FILE, JSON.pretty_generate(results))
puts "\n🎉 Process complete. Data saved to #{OUTPUT_FILE}"
