module CurrentUserConcern
    extend ActiveSupport::Concern

    included do
        before_action :set_current_user
    end

    def set_current_user
        if session[:user_id]
            @current_user = User.find(session[:user_id])
        end
    end

    def require_login
        render json: { errors: ["Please log in"] }, status: :unauthorized unless @current_user
    end

    def require_admin
        render json: { errors: ["Admins only"] }, status: :forbidden unless @current_user.admin?
    end
end
