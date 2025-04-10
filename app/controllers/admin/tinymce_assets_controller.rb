# app/controllers/admin/tinymce_assets_controller.rb
class Admin::TinymceAssetsController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :authenticate_admin_user!

  def create
    file = params[:file]
    uploader = ImageUploader.new
    uploader.store!(file)

    render json: {
      location: uploader.url
    }, layout: false, content_type: "text/html"
  end
end