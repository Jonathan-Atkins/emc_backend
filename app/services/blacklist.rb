class Blacklist
  KEY = "blacklist:names:v1"

  def self.include?(company_name)
    return false if company_name.blank?
    names = Rails.cache.fetch(KEY, expires_in: 15.minutes) { load_names }
    names.include?(company_name.strip.downcase)
  end

  def self.load_names
    BlacklistedCompany.pluck(Arel.sql("LOWER(name)"))
  end

  def self.invalidate_cache!
    Rails.cache.delete(KEY)
  end
end
