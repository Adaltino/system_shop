import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "cardFields",
    "installments",
    "pixContainer"
  ]

  connect() {
    this.toggle()
  }

  toggle() {
    const paymentMethod = document.querySelector("input[name='payment_method']:checked")?.value

    if (paymentMethod === "credit_card" || paymentMethod === "debit_card") {
      this.cardFieldsTarget.classList.remove("hidden")
    } else {
      this.cardFieldsTarget.classList.add("hidden")
    }

    if (paymentMethod === "credit_card") {
      this.installmentsTarget.classList.remove("hidden")
    } else {
      this.installmentsTarget.classList.add("hidden")
    }
  }

  async submit(event) {
    event.preventDefault()

    const form = event.target

    const response = await fetch(form.action, {
      method: "POST",
      body: new FormData(form),
      headers: {
        "Accept": "application/json"
      }
    })

    const data = await response.json()

    if (data.error) {
      alert(data.error)
      return
    }

    // CARTÃO

    if (data.redirect_url) {
      window.location.href = data.redirect_url
      return
    }

    // PIX

    this.showPix(data)
    this.startPolling(data.order_id)
  }

  showPix(data) {
    this.pixContainerTarget.classList.remove("hidden")

    this.pixContainerTarget.innerHTML = `
      <div class="bg-white border rounded-2xl p-6 shadow-sm mt-8">
        <h2 class="text-2xl font-bold mb-6">PIX Payment</h2>

        <img class="mx-auto"
          src="https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=${data.payment.payment_url}"
        >

        <div class="mt-6">
          <p class="font-semibold mb-2">PIX Copy and Paste</p>

          <input class="w-full border rounded-xl px-4 py-3" value="${data.payment.pix_code}" readonly>
        </div>

        <p class="mt-4 text-gray-500">Waiting for payment confirmation...</p>
      </div>
    `
  }

  startPolling(orderId) {
    this.polling = setInterval(async () => {

      const response = await fetch(
        `/orders/${orderId}/status`
      )

      const data = await response.json()
      console.log("data", data);

      if (data.status === "paid") {
        clearInterval(this.polling)

        window.location.href = `/orders/${orderId}`
      }

    }, 3000)
  }
}