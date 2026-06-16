class CheckoutsController < ApplicationController
  def show
    @cart = current_user.cart
  end

  def create
    result = CheckoutService.new(
      user: current_user,
      payment_method: params[:payment_method],
      installments: params[:installments],
      card_number: params[:card_number],
      cvv: params[:cvv],
      expiration_date: params[:expiration_date],
      holder_name: params[:holder_name]
    ).call

    if params[:payment_method] == "pix"
      render json: {
        order_id: result[:order].id,
        payment: result[:payment]
      }
    else
      render json: {
        redirect_url: order_path(result[:order])
      }
    end
  rescue => e
    render json: {
      error: e.message
    }, status: :unprocessable_entity
  end
end
