class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  use_inertia_instance_props

  rescue_from ActiveRecord::RecordInvalid do |exception|
    # raise exception unless request.inertia?
    errors = exception.record.errors

    flash[:alert] = errors.full_messages.first

    redirect_back inertia: {
      errors: exception.record.errors
    }
  end

  rescue_from ActionController::BadRequest do |exception|
    flash[:alert] = exception.message
    redirect_back(fallback_location: root_path, status: :see_other)
  end
end
