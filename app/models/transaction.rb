class Transaction < ApplicationRecord
  belongs_to :user
  enum :transaction_type, { income: 0, expense: 1 }
end
