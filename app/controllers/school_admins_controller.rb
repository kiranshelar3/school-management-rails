class SchoolAdminsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_school
  before_action :ensure_global_admin!

  def new
    debugger
    @user = User.new
  end

  def create
    @user = User.find_by(email: user_params[:email])

    if @user.nil?
      # Create new user
      @user = User.new(user_params.merge(password: 'password', password_confirmation: 'password'))
      @user.school = @school
      if @user.save
        @user.add_role(:school_admin)
        redirect_to @school, notice: "New School Admin created: #{@user.email} (password: password)"
      else
        render :new
      end
    else
      # Existing user — just assign school and role
      if @user.school == @school && @user.school_admin?
        redirect_to @school, alert: "#{@user.email} is already School Admin for this school."
      else
        @user.update(school: @school)
        @user.add_role(:school_admin)
        redirect_to @school, notice: "School Admin assigned: #{@user.email}"
      end
    end
  end

  private

  def set_school
    @school = School.find(params[:school_id])
  end

  def ensure_global_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "Only global Admins can assign School Admins."
    end
  end

  def user_params
    params.require(:user).permit(:name, :email)
  end
end