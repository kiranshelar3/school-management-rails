# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# User.destroy_all
# School.destroy_all
# Course.destroy_all
# Batch.destroy_all
# Enrollment.destroy_all

admin = User.find_or_create_by!(email: 'admin@example.com') do |u|
  u.password = 'password'
  u.name = 'Super Admin'
end
admin.add_role(:admin)

# Create Schools
school1 = School.find_or_create_by!(name: 'Vidyamandir Institute', address: ' Pune')
school2 = School.find_or_create_by!(name: 'Rayan Academy', address: 'Bangalore')

# School Admins
school1_admin = User.find_or_create_by!(email: 'puneadmin@example.com') do |u|
  u.password = 'password'
  u.name = 'Priya waje'
  u.school = school1
end
school1_admin.add_role(:school_admin)

school2_admin = User.find_or_create_by!(email: 'bangaloreadmin@example.com') do |u|
  u.password = 'password'
  u.name = 'Rahul Desai'
  u.school = school2
end
school2_admin.add_role(:school_admin)

course1 = school1.courses.find_or_create_by!(name: 'Full Stack Development', description: 'Complete Ruby on rails  + React course')
course2 = school1.courses.find_or_create_by!(name: 'Data Science & AI', description: 'Python, ML, Deep Learning with projects')

course3 = school2.courses.find_or_create_by!(name: 'Java Full Stack', description: 'Java Spring Boot + Angular')
course4 = school2.courses.find_or_create_by!(name: 'Digital Marketing', description: 'SEO, Google Ads, Social Media')

# Batches for Pune School
batch1 = course1.batches.find_or_create_by!(name: 'Python Batch A - Jan 2026', start_date: '2026-01-15', end_date: '2026-06-15')
batch2 = course1.batches.find_or_create_by!(name: 'Python Batch B - Feb 2026', start_date: '2026-02-01', end_date: '2026-07-01')
batch3 = course2.batches.find_or_create_by!(name: 'Data Science Batch 1', start_date: '2026-01-20')

# Batches for Bangalore School
batch4 = course3.batches.find_or_create_by!(name: 'Java Masters Batch', start_date: '2026-01-10', end_date: '2026-05-10')
batch5 = course4.batches.find_or_create_by!(name: 'Digital Marketing Pro', start_date: '2026-02-15')

# Students for Pune School (with some enrollments)
pune_students = [
  {name: 'Amit Patel', email: 'amit.pune@example.com'},
  {name: 'Sneha Gupta', email: 'sneha.gupta@example.com'},
  {name: 'Vikram Singh', email: 'vikram.singh@example.com'},
  {name: 'Riya Joshi', email: 'riya.joshi@example.com'},
  {name: 'Karan Desai', email: 'karan.desai@example.com'}
]

pune_students.each do |student_data|
  student = User.find_or_create_by!(email: student_data[:email]) do |u|
    u.password = 'password'
    u.name = student_data[:name]
    u.school = school1
  end
  student.add_role(:student)

  # Randomly enroll some in batches (approved with progress)
  if [true, false].sample
    enrollment = batch1.enrollments.find_or_create_by!(user: student) do |e|
      e.status = 'approved'
      e.progress = rand(0..100)
    end
  end
end

# Students for Bangalore School
bangalore_students = [
  {name: 'Anjali Reddy', email: 'anjali.reddy@example.com'},
  {name: 'Sai Krishna', email: 'saikrishna@example.com'},
  {name: 'Meera Nair', email: 'meera.nair@example.com'},
  {name: 'Arjun Menon', email: 'arjun.menon@example.com'}
]

bangalore_students.each do |student_data|
  student = User.find_or_create_by!(email: student_data[:email]) do |u|
    u.password = 'password'
    u.name = student_data[:name]
    u.school = school2
  end
  student.add_role(:student)
end

# Create some pending enrollments for testing
pending_student1 = User.find_or_create_by!(email: 'pending1@example.com') do |u|
  u.password = 'password'
  u.name = 'Rohit Verma'
  u.school = school1
end
pending_student1.add_role(:student)
Enrollment.create!(user: pending_student1, batch: batch2, status: 'pending')

pending_student2 = User.find_or_create_by!(email: 'pending2@example.com') do |u|
  u.password = 'password'
  u.name = 'Pooja Iyer'
  u.school = school2
end
pending_student2.add_role(:student)
Enrollment.create!(user: pending_student2, batch: batch4, status: 'pending')
