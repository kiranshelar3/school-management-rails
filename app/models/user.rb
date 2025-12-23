class User < ApplicationRecord
  rolify
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  belongs_to :school, optional: true
  has_many :batches, through: :enrollments
  has_many :enrollments, dependent: :destroy
  has_many :enrolled_batches, through: :enrollments, source: :batch

  after_create :assign_default_role


  # Helper methods for roles
  def admin?
    has_role?(:admin)
  end

  def school_admin?
    has_role?(:school_admin)
  end

  def student?
    has_role?(:student)
  end

  # New scope: all school_admins for a given school
  scope :school_admins, ->(school) { 
    joins(:roles).where(roles: { name: 'school_admin' }).where(school_id: school.id) 
  }

  private

  def assign_default_role
    add_role(:student) unless role?  # Default to student
  end

end
