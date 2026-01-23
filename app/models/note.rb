class Note < ApplicationRecord
	validates :title, presence: true, length: { minimum: 1, maximum: 255 }
	validates :content, length: { maximum: 10000 }

	scope :recent, -> { order(created_at: :desc) }
	scope :search_title, ->(query) { where('title ILIKE ?', "%#{query}%") }

	def self.search(query)
		where('title ILIKE ? OR content ILIKE ?', "%#{query}%", "%#{query}%")
	end
end
