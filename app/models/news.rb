class News < ApplicationRecord
  mount_uploader :image, ImageUploader
  mount_uploader :document, DocumentUploader
  
  validates :title, presence: true
  validates :content, presence: true
  validates :slug, uniqueness: true, allow_blank: true
  
  before_validation :generate_slug

  def to_param
    slug
  end

  # Define ransackable attributes explicitly for Ransack search
  def self.ransackable_attributes(auth_object = nil)
    # List only the attributes you want to be searchable
    %w[title content published_at featured slug created_at updated_at]
  end
  
  # If you need associations to be searchable too
  def self.ransackable_associations(auth_object = nil)
    []  # Add any associations you want searchable
  end
  
  def generate_slug
    return if title.blank?
    
    # Create the base slug from title
    base_slug = title.parameterize
    
    # Check for uniqueness and append a counter if needed
    new_slug = base_slug
    counter = 0
    
    while News.where(slug: new_slug).where.not(id: id).exists?
      counter += 1
      new_slug = "#{base_slug}-#{counter}"
    end
    
    self.slug = new_slug
  end

end
