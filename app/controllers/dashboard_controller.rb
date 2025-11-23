class DashboardController < ApplicationController
  def index
    @transactions = Transaction.where(user: Current.user).order(date: :desc)
    @income = @transactions.where(transaction_type: :income).sum(:amount)
    @expenses = @transactions.where(transaction_type: :expense).sum(:amount)
    @balance = @income - @expenses
    
    @savings_rate = @income > 0 ? ((@balance / @income) * 100).round(1) : 0
    
    @recent_transactions = @transactions.limit(5)
    @goals = Goal.where(user: Current.user)

    # Logic for Alerts and Suggestions
    @alerts = []
    @suggestions = []

    if @income > 0
      expense_ratio = (@expenses / @income) * 100
      if expense_ratio > 80
        @alerts << "¡Cuidado! Has gastado el #{expense_ratio.round}% de tus ingresos este mes."
      end
      
      suggested_savings = @income * 0.20
      if @balance < suggested_savings
        @suggestions << "Intenta ahorrar al menos #{ActionController::Base.helpers.number_to_currency(suggested_savings)} (20% de tus ingresos)."
      end
    end

    @goals.each do |goal|
      if goal.current_amount >= goal.target_amount
        @alerts << "¡Felicidades! Has alcanzado tu meta '#{goal.name}'."
      elsif goal.deadline && goal.deadline < Date.current + 7.days
        @alerts << "Tu meta '#{goal.name}' vence pronto (#{goal.deadline.strftime('%d/%m')})."
      end
    end
  end
end
