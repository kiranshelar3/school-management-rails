require 'rails_helper'

RSpec.describe Enrollment, type: :model do
  let(:user) { create(:user, :student) }
  let(:batch) { create(:batch) }

  it "defaults to pending status and 0 progress" do
    enrollment = Enrollment.create(user: user, batch: batch)
    expect(enrollment.status).to eq('pending')
    expect(enrollment.progress).to eq(0)
  end

  it "prevents duplicate enrollment for same user and batch" do
    Enrollment.create!(user: user, batch: batch)
    duplicate = Enrollment.new(user: user, batch: batch)
    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:user_id]).to include("already enrolled in this batch")
  end

  it "allows approved status" do
    enrollment = Enrollment.create!(user: user, batch: batch, status: 'approved', progress: 75)
    expect(enrollment.approved?).to be true
    expect(enrollment.progress).to eq(75)
  end
end