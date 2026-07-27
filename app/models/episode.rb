# frozen_string_literal: true

class Episode < ApplicationRecord
  belongs_to :podcast

  validates :title, presence: true
  validates :description, presence: true, length: { maximum: 5000 }
  validates :audio_url, presence: true
  validates :published_at, presence: true

  scope :recent, -> { order(published_at: :desc) }
  scope :search, ->(query) {
    return none if query.blank?

    like = "%#{sanitize_sql_like(query)}%"
    where("title LIKE ? OR description LIKE ?", like, like)
  }

  # Podcast title for display
  def podcast_title
    podcast.title
  end
end
