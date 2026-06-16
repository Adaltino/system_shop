class CheckoutService
  def initialize(user:, payment_method:, installments:, card_number: nil, cvv: nil, expiration_date: nil, holder_name: nil)
    @user = user
    @cart = user.cart
    @payment_method = payment_method
    @installments = installments
    @card_number = card_number
    @cvv = cvv
    @expiration_date = expiration_date
    @holder_name = holder_name
  end

  def call
    validate_cart!
    validate_stock!

    ActiveRecord::Base.transaction do
      create_order
      create_order_items
      update_stock
      clear_cart
    end

    payment_response = process_payment

    {
      order: order,
      payment: payment_response
    }
  end

  private

  attr_reader :user, :cart, :order, :payment_method, :installments, :card_number, :cvv, :expiration_date, :holder_name

  def validate_cart!
    raise "Cart is empty" if cart.cart_items.empty?
  end

  def validate_stock!
    cart.cart_items.each do | item |
      stock = item.product.stock

      if stock.quantity < item.quantity
        raise "Insufficient stock for #{item.product.name}"
      end
    end
  end

  def create_order
    @order = Order.create!(
      user: user,
      status: :pending,
      total_price: 0
    )
  end

  def create_order_items
    total_price = 0

    cart.cart_items.each do | item |
      product = item.product

      OrderItem.create!(
        order: order,
        product: product,
        quantity: item.quantity,
        price: product.price
      )

      total_price += product.price * item.quantity
    end

    order.update!(
      total_price: total_price
    )
  end

  def update_stock
    cart.cart_items.each do | item |
      stock = item.product.stock

      stock.update!(
        quantity: stock.quantity - item.quantity
      )
    end
  end

  def process_payment
    if payment_method == "pix"
      PaymentGatewayService.new(
        order,
        payment_method: payment_method,
        installments: installments,
        card_number: card_number,
        cvv: cvv,
        expiration_date: expiration_date,
        holder_name: holder_name,
        idempotency_key: SecureRandom.uuid
      ).call
    else
      ProcessPaymentJob.perform_later(
        order.id,
        payment_method,
        installments,
        card_number,
        cvv,
        expiration_date,
        holder_name
      )
    end
  end

  def clear_cart
    cart.cart_items.destroy_all
  end
end
