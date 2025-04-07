class Post < ApplicationRecord
  has_rich_text :content

  scope :published, -> { where(published_at: ..Time.current) }
  scope :scheduled, -> { where(published_at: Time.current..) }
  # scope :scheduled, -> { where("published_at > ?", Time.current) }
  scope :unpublished, -> { where(published_at: nil) }

  def published?
    published_at.present? && published_at.past?
  end

  def scheduled?
    published_at.present? && published_at.future?
  end
end
