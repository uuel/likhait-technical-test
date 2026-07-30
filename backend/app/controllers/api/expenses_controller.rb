class Api::ExpensesController < ApplicationController
  def index
    Rails.logger.info "===== Expenses#index ====="

    log_debug("Params:", params)

    expenses = Expense.includes(:category).order(date: :desc)

    Rails.logger.info "Initial expense count: #{expenses.count}"

    if params[:year].present? && params[:month].present?
      year = params[:year].to_i
      month = params[:month].to_i

      Rails.logger.info "Year: #{year}"
      Rails.logger.info "Month: #{month}"

      start_date = Date.new(year, month, 1)
      end_date = start_date.end_of_month

      Rails.logger.info "Start Date: #{start_date}"
      Rails.logger.info "End Date: #{end_date}"

      expenses = expenses.where(
        created_at: start_date.beginning_of_day..end_date.end_of_day
      )

      Rails.logger.info "Filtered expense count: #{expenses.count}"
    end

    expenses.each do |expense|
      Rails.logger.info "----------------------"
      Rails.logger.info "ID: #{expense.id}"
      Rails.logger.info "Description: #{expense.description}"
      Rails.logger.info "Amount: #{expense.amount}"
      Rails.logger.info "Category ID: #{expense.category_id}"
      Rails.logger.info "Category Name: #{expense.category.name}"
      Rails.logger.info "Date: #{expense.date}"
      Rails.logger.info "Created At: #{expense.created_at}"
    end

    render json: expenses.map { |expense| format_expense(expense) }
  end

  def create
    Rails.logger.info "===== Expenses#create ====="
    Rails.logger.info expense_params.inspect

    expense = Expense.new(expense_params)

    Rails.logger.info expense.inspect

    if expense.save
      Rails.logger.info "Expense saved successfully!"
      Rails.logger.info expense.inspect

      render json: format_expense(expense), status: :created
    else
      Rails.logger.error "Save failed!"
      Rails.logger.error expense.errors.full_messages.inspect

      render json: { errors: expense.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    Rails.logger.info "===== Expenses#update ====="
    Rails.logger.info "ID: #{params[:id]}"
    Rails.logger.info expense_params.inspect

    expense = Expense.find(params[:id])

    Rails.logger.info "Before update:"
    Rails.logger.info expense.inspect

    if expense.update(expense_params)
      Rails.logger.info "After update:"
      Rails.logger.info expense.inspect

      render json: format_expense(expense)
    else
      Rails.logger.error expense.errors.full_messages.inspect

      render json: { errors: expense.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    expense = Expense.find(params[:id])

    log_debug("Deleting Expense", expense)

    expense.destroy

    Rails.logger.info "Expense deleted."

    head :no_content
  end

  private

  def expense_params
    params.require(:expense).permit(:description, :amount, :category_id, :date)
  end

  def format_expense(expense)
    {
      id: expense.id,
      description: expense.description,
      amount: expense.amount.to_f,
      category: expense.category.name,
      date: expense.date.to_s,
      created_at: expense.created_at,
      updated_at: expense.updated_at
    }
  end

  def log_debug(title, value)
    Rails.logger.info "========== #{title} =========="
    Rails.logger.info value.inspect
  end
end
