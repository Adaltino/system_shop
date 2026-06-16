# Preview all emails at http://localhost:3000/rails/mailers/order_mailer
class OrderMailerPreview < ActionMailer::Preview
  def payment_approved
    order = Order.last

    OrderMailer.payment_approved(order)
  end
end
