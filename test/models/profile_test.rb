require "test_helper"

class ProfileTest < ActiveSupport::TestCase
  test "is valid with required attributes" do
    profile = Profile.new(name: "Juho", headline: "Student", bio: "Building projects")

    assert profile.valid?
  end

  test "is invalid without required attributes" do
    profile = Profile.new

    assert_not profile.valid?
    assert_includes profile.errors[:name], "can't be blank"
    assert_includes profile.errors[:headline], "can't be blank"
    assert_includes profile.errors[:bio], "can't be blank"
  end
end
