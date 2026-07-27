# frozen_string_literal: true

class Podcast < ApplicationRecord
  has_many :episodes, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true, length: { maximum: 2000 }
  validates :image_url, presence: true
  validates :website, presence: true
end
