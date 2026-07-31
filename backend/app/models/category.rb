class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy

  before_validation :normalize_name

  validates :name, presence: true,
                    uniqueness: { case_sensitive: false },
                    length: { maximum: 100 }

  private

  def normalize_name
    self.name = name.strip.squeeze(" ") if name.present?
  end
end