class EnrollmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_school
  before_action :set_course
  before_action :set_batch

  def new
    # Check if user already has an enrollment (pending, approved, or denied)
    if @batch.enrollments.exists?(user: current_user)
      redirect_to school_course_batch_path(@school, @course, @batch),
                   alert: "You have already requested or are enrolled in this batch."
      return
    end

    @enrollment = @batch.enrollments.build(user: current_user)
  end

  def create
    # Prevent duplicate requests
    if @batch.enrollments.exists?(user: current_user)
      redirect_to school_course_batch_path(@school, @course, @batch),
                   alert: "You have already requested enrollment."
      return
    end

    @enrollment = @batch.enrollments.build(user: current_user, status: 'pending', progress: 0)

    if @enrollment.save
      redirect_to school_course_batch_path(@school, @course, @batch),
                   notice: "Enrollment request sent! Waiting for approval."
    else
      render :new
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
    @batch = @course.batches.find(params[:batch_id])
  end
end