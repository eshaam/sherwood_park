# app/controllers/admin/froala_controller.rb
module Admin
  class FroalaController < ApplicationController
    skip_before_action :verify_authenticity_token
    before_action :authenticate_admin_user!
    
    def upload_image
      uploader = ImageUploader.new
      uploader.store!(params[:file])
      render json: { link: uploader.url }
    end
    
    def upload_file
      uploader = DocumentUploader.new
      uploader.store!(params[:file])
      render json: { link: uploader.url }
    end
  end
end