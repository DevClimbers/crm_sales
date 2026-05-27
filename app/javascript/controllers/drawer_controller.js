import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.backdrop = document.getElementById("drawer_backdrop")
    this.frame    = this.element.querySelector("turbo-frame")

    this.frameLoadHandler    = () => this.open()
    this.backdropClickHandler = () => this.close()

    this.frame.addEventListener("turbo:frame-load", this.frameLoadHandler)
    this.backdrop.addEventListener("click", this.backdropClickHandler)
  }

  disconnect() {
    this.frame?.removeEventListener("turbo:frame-load", this.frameLoadHandler)
    this.backdrop?.removeEventListener("click", this.backdropClickHandler)
  }

  open() {
    this.element.classList.remove("translate-x-full")
    this.backdrop.classList.remove("hidden")
    document.body.classList.add("overflow-hidden")
  }

  close() {
    this.element.classList.add("translate-x-full")
    this.backdrop.classList.add("hidden")
    document.body.classList.remove("overflow-hidden")
    this.frame.innerHTML = ""
    this.frame.removeAttribute("src")
    this.frame.removeAttribute("complete")
  }
}
