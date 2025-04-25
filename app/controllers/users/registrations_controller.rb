class Users::RegistrationsController < Devise::RegistrationsController
  private

  def sign_up_params
    params.require(:user).permit(:email, :password, :password_confirmation, :address, :city, :province)
  end

  def account_update_params
    params.require(:user).permit(:email, :password, :password_confirmation, :current_password, :address, :city, :province)
  end
end