class Document < ApplicationRecord
  has_one_attached :file

  validates :title, presence: true
  validate :acceptable_file

  private

  def acceptable_file
    return unless file.attached?

    if file.byte_size > 5.megabytes
      errors.add(:file, "is too big. Maximum size is 5MB")
    end

    acceptable_types = [
      "image/jpeg",
      "image/png",
      "application/pdf"
    ]

    unless acceptable_types.include?(file.content_type)
      errors.add(:file, "must be JPEG, PNG or PDF")
    end
  end
end