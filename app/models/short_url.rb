class ShortUrl < ApplicationRecord
  belongs_to :user

  validates :original_url, presence: true, format: URI::DEFAULT_PARSER.make_regexp(%w[http https])
  validates :code, presence: true, uniqueness: true

  before_validation :generate_unique_code, on: :create

  def increment_clicks!
    ShortUrl.increment_counter(:clicks, id)
  end

  private

  def generate_unique_code
    return if code.present?

    self.code = loop do
      candidate = self.class.random_code(6)
      break candidate unless self.class.exists?(code: candidate)
    end
  end

  def self.random_code(length = 6)
    chars = ('0'..'9').to_a + ('a'..'z').to_a + ('A'..'Z').to_a
    Array.new(length) { chars.sample }.join
  end
end
