require 'rails_helper'

RSpec.describe Expense, type: :model do
  let(:category) { Category.create!(name: "Food") }

  describe "validations" do
    it "is valid with a date today" do
      expense = Expense.new(
        description: "Lunch",
        amount: 10.00,
        category: category,
        date: Date.current
      )
      expect(expense).to be_valid
    end

    it "is valid with a date in the past" do
      expense = Expense.new(
        description: "Lunch",
        amount: 10.00,
        category: category,
        date: 5.days.ago.to_date
      )
      expect(expense).to be_valid
    end

    it "is invalid with a date in the future" do
      expense = Expense.new(
        description: "Lunch",
        amount: 10.00,
        category: category,
        date: 1.day.from_now.to_date
      )
      expect(expense).not_to be_valid
      expect(expense.errors[:date]).to include("cannot be in the future")
    end
  end
end