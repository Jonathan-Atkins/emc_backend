# The blacklist:import rake task reads a CSV of company names (default: ~/Desktop/blacklist_companies.csv)
# and inserts them into the blacklisted_companies table. It normalizes headers, skips duplicates,
# and saves optional notes if present. Run with:
# bin/rails blacklist:import           # use default CSV
# bin/rails blacklist:import CSV=~/Desktop/blacklist.csv   # custom CSV

namespace :blacklist do
  desc "Import blacklist from CSV on Desktop (blacklist_companies.csv with a 'name' column)"
  task import: :environment do
    require "csv"

    default_path = File.expand_path("~/Desktop/blacklist_companies.csv")
    path = File.expand_path(ENV["CSV"] || default_path)
    abort "CSV file not found at #{path}" unless File.exist?(path)

    # header normalizer: remove BOM, trim, downcase
    normalize_header = ->(h) { h.to_s.sub(/\A\uFEFF/, "").strip.downcase }

    count = 0
    CSV.foreach(
      path,
      headers: true,
      encoding: "bom|utf-8",
      header_converters: normalize_header
    ) do |row|
      name = row["name"].to_s.strip
      next if name.empty?

      BlacklistedCompany.find_or_create_by!(name: name) do |rec|
        rec.note = row["note"]
      end

      count += 1
    end

    Blacklist.invalidate_cache! if defined?(Blacklist)
    puts "Imported #{count} names from #{path}"
  end
end
