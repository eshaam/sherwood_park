ActiveAdmin.register News do
  permit_params :title, :content, :published_at, :featured, :image, :document, :slug
  
  controller do
    def find_resource
      scoped_collection.find_by!(slug: params[:id])
    end
  end

  form do |f|
    f.inputs 'News Details' do
      f.input :title
      f.input :slug, hint: "Leave blank to auto-generate from title"
      f.input :content, input_html: { class: 'tinymce' }
      f.input :published_at, as: :datepicker
      f.input :featured
      f.input :image, as: :file, hint: f.object.image.present? ? image_tag(f.object.image.url, width: 200) : ''
      f.input :document, as: :file, hint: f.object.document.present? ? link_to('Download', f.object.document.url) : ''
    end
    f.actions
  end
  
  show do
    attributes_table do
      row :title
      row :slug
      row :content do |news|
        raw news.content
      end
      row :published_at
      row :featured
      row :image do |news|
        image_tag news.image.url, width: 200 if news.image.present?
      end
      row :document do |news|
        link_to 'Download', news.document.url if news.document.present?
      end
      row :created_at
      row :updated_at
    end
  end
  
  # Add custom filter for slug
  filter :title
  filter :slug
  filter :published_at
  filter :featured
  filter :created_at
end