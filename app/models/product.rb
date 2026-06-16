class Product < ApplicationRecord
  belongs_to :category
  has_one :stock, dependent: :destroy
  has_many :cart_items, dependent: :destroy
  has_many :order_items, dependent: :destroy

  validates :name, presence: true
  validates :price, presence: true
  validates :sku, presence: true, uniqueness: true

  accepts_nested_attributes_for :stock
end
