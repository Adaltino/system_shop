class User < ApplicationRecord
  has_one :cart, dependent: :destroy
  has_many :orders

  after_create :create_default_cart

  enum :role, {
    customer: 0,
    admin: 1
  }
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable


  private

  def create_default_cart
    create_cart!
  end
end
