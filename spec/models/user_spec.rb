require 'rails_helper'

RSpec.describe User, type: :model do
  it "assigns student role by default" do
    user = create(:user)
    expect(user.has_role?(:student)).to be true
  end

  it "can have admin role" do
    user = create(:user, :admin)
    expect(user.admin?).to be true
  end

  it "can have school_admin role" do
    user = create(:user, :school_admin)
    expect(user.school_admin?).to be true
  end
end