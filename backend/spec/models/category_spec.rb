require 'rails_helper'

RSpec.describe Category, type: :model do
  describe "validations" do
    it "is valid with a unique, present name" do
      category = Category.new(name: "Groceries")
      expect(category).to be_valid
    end

    it "is invalid without a name" do
      category = Category.new(name: "")
      expect(category).not_to be_valid
      expect(category.errors[:name]).to include("can't be blank")
    end

    it "is invalid with a duplicate name" do
      Category.create!(name: "Groceries")
      duplicate = Category.new(name: "Groceries")
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:name]).to include("has already been taken")
    end

    it "is invalid with a name longer than 100 characters" do
      category = Category.new(name: "A" * 101)
      expect(category).not_to be_valid
      expect(category.errors[:name]).to include("is too long (maximum is 100 characters)")
    end

    it "is valid with a name exactly 100 characters long" do
      category = Category.new(name: "A" * 100)
      expect(category).to be_valid
    end
  end

  describe "associations" do
    it "destroys associated expenses when destroyed" do
      category = Category.create!(name: "Groceries")
      category.expenses.create!(description: "Milk", amount: 3.50, date: Date.today)

      expect { category.destroy }.to change(Expense, :count).by(-1)
    end
  end
end