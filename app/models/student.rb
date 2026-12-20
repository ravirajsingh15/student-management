class Student < ApplicationRecord
  before_validation :normalize_fields

  validates :name, presence: true
  validates :email, presence: true,
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone, presence: true,
                    format: { with: /\A[0-9+\-\s()]{7,20}\z/, message: "must be a valid phone number" }
  validates :course, presence: true

  private

  def normalize_fields
    self.name = name.to_s.strip
    self.email = email.to_s.strip.downcase
    self.phone = phone.to_s.strip
    self.course = course.to_s.strip
  end
end
