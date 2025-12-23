class Enrollment < ApplicationRecord
  belongs_to :user
  belongs_to :batch

  validates :user_id, uniqueness: { scope: :batch_id, message: "already enrolled in this batch" }

  # enum :status, [:pending, :approved, :denied]
  enum :status, { pending: 'pending', approved: 'approved', denied: 'denied' }, default: :pending

  scope :approved, -> { where(status: 'approved') }
  scope :pending,  -> { where(status: 'pending') }

  after_initialize :set_defaults

  private

  def set_defaults
    self.status ||= 'pending'
    self.progress ||= 0
  end
end