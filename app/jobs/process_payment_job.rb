class ProcessPaymentJob < ApplicationJob
  queue_as :default

  def perform(
    order_id,
    payment_method,
    installments,
    card_number,
    cvv,
    expiration_date,
    holder_name
  )
    order = Order.find(order_id)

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
  end
end
