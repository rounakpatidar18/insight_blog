class ApplicationController < ActionController::Base
  before_action :authenticate_user!

  protected

  def after_sign_in_path_for(_resource)
    posts_path
  end

  def after_sign_out_path_for(_resource_or_scope)
    unauthenticated_root_path
  end
end
