class CoursesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_school
  before_action :set_course, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user!

  def index
    @courses = @school.courses
  end

  def show
  end

  def new
    @course = @school.courses.build
  end

  def create
    @course = @school.courses.build(course_params)
    if @course.save
      redirect_to school_courses_path(@school), notice: 'Course created successfully!'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      redirect_to school_course_path(@school, @course), notice: 'Course updated.'
    else
      render :edit
    end
  end

  def destroy
    @course.destroy
    redirect_to school_courses_path(@school), notice: 'Course deleted.'
  end

  private

  def set_school
    @school = School.find(params[:school_id])
  end

  def set_course
    @course = @school.courses.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name, :description)
  end

  def authorize_user!
    unless current_user.admin? || (current_user.school_admin? && current_user.school == @school)
      redirect_to @school, alert: "You are not authorized to manage courses for this school."
    end
  end
end