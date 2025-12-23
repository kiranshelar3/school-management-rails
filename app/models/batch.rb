class Batch < ApplicationRecord
  belongs_to :course
  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments, source: :user

  validates :name, :start_date, presence: true
  validates :end_date, comparison: { greater_than: :start_date }, allow_nil: true
end