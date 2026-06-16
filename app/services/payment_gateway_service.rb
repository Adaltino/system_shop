class PaymentGatewayService
  PAYMENT_API_URL = ENV["PAYMENT_API_URL"]

  def initialize(
    order,
    payment_method:,
    installments: nil,
    card_number: nil,
    cvv: nil,
    expiration_date: nil,
    holder_name: nil,
    idempotency_key:
  )
    @order = order
    @payment_method = payment_method
    @installments = installments
    @card_number = card_number
    @cvv = cvv
    @expiration_date = expiration_date
    @holder_name = holder_name
    @idempotency_key = idempotency_key
  end

  def call
    response = Faraday.post(
      PAYMENT_API_URL,
      request_body.to_json,
      headers
    )

    JSON.parse(response.body)
  end

  private

  attr_reader :order,
              :payment_method,
              :installments,
              :card_number,
              :cvv,
              :expiration_date,
              :holder_name,
              :idempotency_key

  def request_body
    {
      payment: {
        external_order_id: order.id,
        amount: order.total_price,
        payment_method: payment_method,
        installments: installments,
        card_number: card_number,
        cvv: cvv,
        expiration_date: expiration_date,
        holder_name: holder_name,
        idempotency_key: idempotency_key
      }
    }
  end

  def headers
    {
      "Content-Type" => "application/json",
      "Authorization" => "Bearer #{ENV['PAYMENT_API_TOKEN']}"
    }
  end
end
