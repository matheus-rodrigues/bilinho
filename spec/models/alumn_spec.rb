require 'rails_helper'

RSpec.describe Alumn, type: :model do
  subject(:alumn) {build(:alumn)}

  it "name is not empty" do
    expect(alumn.name).not_to be_empty
  end

  it "name is a string" do
    expect(alumn.name).to be_a(String)
  end

  it "gender is valid" do
    expect(alumn.gender).to satisfy{|g| g == "M" or g == "F"}
  end
end
