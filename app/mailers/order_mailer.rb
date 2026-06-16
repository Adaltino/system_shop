class OrderMailer < ApplicationMailer
  def payment_approved(order)
    @order = order

    mail(
      to: @order.user.email,
      subject: "Pagamento aprovado"
    )
  end
end
