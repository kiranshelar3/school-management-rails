require 'rails_helper'

RSpec.describe "School Management Flow", type: :request do
include Devise::Test::IntegrationHelpers

  let(:global_admin) { create(:user, :admin) }
  let(:school) { create(:school) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:student) { create(:user, :student, school: school) }
  let(:course) { create(:course, school: school) }
  let(:batch) { create(:batch, course: course) }

  scenario "Global Admin creates a school and assigns SchoolAdmin" do
    sign_in global_admin, scope: :user
    get schools_path
    expect(response).to be_successful

    # Create school
    post schools_path, params: { school: { name: "New School", address: "ABC Road" } }
    expect(response).to redirect_to(schools_path)
    expect(School.exists?(name: "New School")).to be true

    new_school = School.last

    # Assign SchoolAdmin
    post school_school_admins_path(new_school), params: { user: { email: "newadmin@example.com", name: "New Admin" } }
    expect(response).to redirect_to(new_school)
    expect(flash[:notice]).to match(/School Admin/)
    expect(User.last.school_admin?).to be true
  end

  scenario "SchoolAdmin creates course and batch" do
    sign_in school_admin, scope: :user

    post school_courses_path(school), params: { course: { name: "Physics", description: "Grade 10" } }
    expect(response).to redirect_to(school_courses_path(school))

    new_course = school.courses.last

    post school_course_batches_path(school, new_course), params: { batch: { name: "Physics Batch", start_date: Date.today } }
    expect(response).to redirect_to(school_course_batches_path(school, new_course))
  end

  scenario "Student requests enrollment and SchoolAdmin approves" do
    sign_in student, scope: :user

    # Request enrollment
    get new_school_course_batch_enrollment_path(school, course, batch)
    expect(response).to be_successful

    post school_course_batch_enrollments_path(school, course, batch)
    expect(flash[:notice]).to match(/request sent/)

    enrollment = Enrollment.last
    expect(enrollment.pending?).to be true

    # SchoolAdmin approves
    sign_out student
    sign_in school_admin, scope: :user

    patch approve_enrollment_school_course_batch_path(school, course, batch, enrollment_id: enrollment.id)
    expect(response).to redirect_to(school_course_batch_path(school, course, batch))
    expect(enrollment.reload.approved?).to be true
  end

  scenario "Approved students see classmates and progress" do
    enrollment1 = create(:enrollment, user: student, batch: batch, status: 'approved', progress: 80)
    enrollment2 = create(:enrollment, batch: batch, status: 'approved', progress: 90)

    sign_in student, scope: :user
    get school_course_batch_path(school, course, batch)

    expect(response.body).to include("You are enrolled")
    expect(response.body).to include(enrollment2.user.name)
    expect(response.body).to include("90%")
  end
end