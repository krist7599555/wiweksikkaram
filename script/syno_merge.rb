# merge syno_ai.csv + syno.csv by id (syno_id)
require "csv"

a = CSV.read("syno_filelist.csv", headers: true).map { [it["syno_id"], it.to_h] }.to_h
b = CSV.read("syno_ai.csv", headers: true).map { [it["syno_id"], it.to_h] }.to_h
keys = ["syno_id", "date", "title"] + (a["syno_001"].keys + b["syno_001"].keys).reject { it == "syno_id" || it == "date" || it == "title" }.sort.uniq
syno_ids = (a.keys + b.keys).sort.uniq
CSV.open("syno_merged.csv", "w") do |csv|
  csv << keys

  syno_ids.each do |id|
    csv << keys.map { |key| a[id].has_key?(key) ? a[id][key] : b[id][key] }
  end
end
