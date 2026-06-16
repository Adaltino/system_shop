class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  enum :status, {
    pending: 0,
    paid: 1,
    refused: 2
  }
end
