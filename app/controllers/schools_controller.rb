class SchoolsController < ApplicationController
  # before_action :authenticate_user!, except: [:index, :show]  # Require login for create/edit
  before_action :authenticate_user!
  before_action :set_school, only: [:show, :edit, :update, :destroy]
  before_action :authorize_school_edit!, only: [:edit, :update, :destroy]
  before_action :authorize_admin_only!, only: [:new, :create]  # Only global Admin creates schools

  def index
    @schools = School.all
  end

  def show
  end

  def new
    @school = School.new
  end

  def create
    @school = School.new(school_params)
    if @school.save
      redirect_to schools_path, notice: 'School created.'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @school.update(school_params)
      redirect_to schools_path, notice: 'School updated successfully!'
    else
      render :edit
    end
  end

  def destroy
    @school.destroy
    redirect_to schools_path, notice: 'School deleted.'
  end


  private

  def set_school
    @school = School.find(params[:id])
  end

  def school_params
    params.require(:school).permit(:name, :address)
  end

  def authorize_admin_only!
    unless current_user&.admin?
      redirect_to root_path, alert: 'Only global Admins can perform this action.'
    end
  end

  def authorize_school_edit!
    unless current_user&.admin? || (current_user&.school_admin? && current_user.school == @school)
      redirect_to @school, alert: 'You are not authorized to edit this school.'
    end
  end

end
