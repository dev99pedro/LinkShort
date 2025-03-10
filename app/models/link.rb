class Link < ApplicationRecord
  before_create :generate_short_url

  validates :original_url, presence: true, format: URI::DEFAULT_PARSER.make_regexp(%w[http https])

  private

  def generate_short_url
    self.short_url = "https://shorturl/" + SecureRandom.alphanumeric(6)
  end

end
