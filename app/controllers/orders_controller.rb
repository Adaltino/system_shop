class OrdersController < ApplicationController
  skip_before_action :verify_authenticity_token, only: :payment_callback
  skip_before_action :authenticate_user!, only: :payment_callback
  before_action :authenticate_internal_request!, only: :payment_callback

  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  def status
    order = current_user.orders.find(params[:id])

    render json: {
      status: order.status
    }
  end

  def show
    @order = current_user.orders.find(params[:id])
  end

  def payment_callback
    order = Order.find(params[:id])

    status = params[:status] == "approved" ? :paid : :refused
    order.update!(status: status)

    if order.paid?
      OrderMailer.payment_approved(order).deliver_later
    end

    head :ok
  end
end
