class Portfolio < ApplicationRecord
  has_one_attached :shared_file

  validates :period, :title, :main_content, :tech_stack, presence: true
  validates :share_url,
            format: { with: /\Ahttps?:\/\/\S+\z/, message: "must start with http:// or https://" },
            allow_blank: true

  scope :recent_first, -> { order(created_at: :desc) }

  scope :search, lambda { |query|
    return all if query.blank?

    escaped = "%#{sanitize_sql_like(query.strip)}%"
    where(
      "period LIKE :q OR title LIKE :q OR main_content LIKE :q OR tech_stack LIKE :q OR notes LIKE :q",
      q: escaped
    )
  }
end
