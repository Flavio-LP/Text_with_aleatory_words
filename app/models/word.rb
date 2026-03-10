class Word < ApplicationRecord
  DIFFICULTIES = %w[easy medium hard].freeze

  validates :content, :translation, presence: true
  validates :difficulty, inclusion: { in: DIFFICULTIES }

  scope :by_difficulty, ->(level) { where(difficulty: level) }

  def self.random_for(difficulty)
    by_difficulty(difficulty).order("RANDOM()").first
  end
end
