class TransactionsController < ApplicationController
  def index
    @transactions = Current.user.transactions.order(date: :desc)
  end

  def new
    @transaction = Transaction.new
  end

  def create
    @transaction = Current.user.transactions.build(transaction_params)

    if @transaction.save
      redirect_to transactions_path, notice: "Transacción registrada exitosamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @transaction = Current.user.transactions.find(params[:id])
  end

  def update
    @transaction = Current.user.transactions.find(params[:id])

    if @transaction.update(transaction_params)
      redirect_to transactions_path, notice: "Transacción actualizada exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @transaction = Current.user.transactions.find(params[:id])
    @transaction.destroy
    redirect_to transactions_path, notice: "Transacción eliminada exitosamente."
  end

  private

  def transaction_params
    params.require(:transaction).permit(:amount, :date, :category, :transaction_type)
  end
end
