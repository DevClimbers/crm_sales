import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["field", "status"]
  static values  = { url: String }

  connect() {
    this.timer = null
  }

  schedule() {
    clearTimeout(this.timer)
    this.timer = setTimeout(() => this.save(), 1000)
    if (this.hasStatusTarget) this.statusTarget.textContent = "..."
  }

  async save() {
    const response = await fetch(this.urlValue, {
      method:  "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("[name=csrf-token]").content
      },
      body: JSON.stringify({ prospect: { notes: this.fieldTarget.value } })
    })
    if (this.hasStatusTarget) {
      this.statusTarget.textContent = response.ok ? "Guardado" : "Error"
      setTimeout(() => { this.statusTarget.textContent = "" }, 2000)
    }
  }
}
