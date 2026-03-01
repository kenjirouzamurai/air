module Api
  class BaseController < ApplicationController
    before_action :authenticate_user!
    before_action :auto_login_for_development,
      if: -> { Rails.env.development? && ENV["AUTO_LOGIN"].present? }

    rescue_from StandardError do |_exception|
      @errors = ["エラーが発生しました。"]
      render("api/layouts/error", status: :internal_server_error)
    end

    rescue_from ActiveRecord::RecordInvalid do |exception|
      @errors = exception.record.errors.full_messages
      render("api/layouts/error", status: :unprocessable_content)
    end

    rescue_from ActiveRecord::RecordNotFound do |_exception|
      @errors = ["リソースが見つかりません"]
      render("api/layouts/error", status: :not_found)
    end

    private

    def auto_login_for_development
      return if user_signed_in?

      sign_in(User.first)
    end
  end
end
