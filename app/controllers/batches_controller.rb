class BatchesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_school
  before_action :set_course
  before_action :set_batch, only: [:show, :edit, :update, :destroy, :approve_enrollment, :deny_enrollment]
  before_action :authorize_user!, except: [:index, :show]

  def index
    @batches = @course.batches
  end

  def show
    @enrollments = @batch.enrollments.includes(:user)
  end

  def new
    @batch = @course.batches.build
  end

  def create
    @batch = @course.batches.build(batch_params)
    if @batch.save
      redirect_to school_course_batches_path(@school, @course), notice: 'Batch created successfully!'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @batch.update(batch_params)
      redirect_to school_course_batch_path(@school, @course, @batch), notice: 'Batch updated.'
    else
      render :edit
    end
  end

  def destroy
    @batch.destroy
    redirect_to school_course_batches_path(@school, @course), notice: 'Batch deleted.'
  end

  def approve_enrollment
    enrollment = @batch.enrollments.pending.find_by(id: params[:enrollment_id])
    if enrollment
      enrollment.update(status: 'approved')
      redirect_to school_course_batch_path(@school, @course, @batch), notice: "Student approved."
    else
      redirect_to school_course_batch_path(@school, @course, @batch), alert: "Enrollment request not found."
    end
  end

  def deny_enrollment
    debugger
    enrollment = @batch.enrollments.pending.find_by(id: params[:enrollment_id])
    if enrollment
      enrollment.update(status: 'denied')
      redirect_to school_course_batch_path(@school, @course, @batch), notice: "Enrollment denied."
    else
      redirect_to school_course_batch_path(@school, @course, @batch), alert: "Enrollment request not found."
    end
  end

  private

  def set_school
    @school = School.find(params[:school_id])
  end

  def set_course
    @course = @school.courses.find(params[:course_id])
  end

  def set_batch
    @batch = @course.batches.find(params[:id])
  end

  def batch_params
    params.require(:batch).permit(:name, :start_date, :end_date)
  end

  def authorize_user!
    unless current_user.admin? || (current_user.school_admin? && current_user.school == @school)
      redirect_to @school, alert: "Not authorized to manage batches."
    end
  end

end