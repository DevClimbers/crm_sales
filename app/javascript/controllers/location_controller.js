import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["country", "state", "city"]

  connect() {
    if (this.countryTarget.value) {
      this.loadStates(true)
    }
  }

  countryChanged() {
    this.clearSelect(this.stateTarget)
    this.clearSelect(this.cityTarget)
    if (this.countryTarget.value) this.loadStates(false)
  }

  stateChanged() {
    this.clearSelect(this.cityTarget)
    if (this.stateTarget.value) this.loadCities(false)
  }

  async loadStates(preserveSelection) {
    const country = this.countryTarget.value
    const currentState = this.stateTarget.dataset.current

    const res    = await fetch(`/locations/states?country=${country}`)
    const states = await res.json()

    this.populateSelect(this.stateTarget, states, "code", "name",
      preserveSelection ? currentState : null)

    if (this.stateTarget.value) this.loadCities(preserveSelection)
  }

  async loadCities(preserveSelection) {
    const country   = this.countryTarget.value
    const stateCode = this.stateTarget.value
    const currentCity = this.cityTarget.dataset.current

    const res    = await fetch(`/locations/cities?country=${country}&state=${stateCode}`)
    const cities = await res.json()

    this.populateSelect(
      this.cityTarget,
      cities.map(c => ({ value: c, label: c })),
      "value", "label",
      preserveSelection ? currentCity : null
    )
  }

  clearSelect(select) {
    select.innerHTML = '<option value="">Seleccionar...</option>'
    select.disabled = true
  }

  populateSelect(select, items, valueKey, labelKey, selected) {
    select.innerHTML = '<option value="">Seleccionar...</option>'
    items.forEach(item => {
      const opt = document.createElement("option")
      opt.value       = item[valueKey]
      opt.textContent = item[labelKey]
      if (selected && (item[valueKey] === selected || item[labelKey] === selected)) {
        opt.selected = true
      }
      select.appendChild(opt)
    })
    select.disabled = items.length === 0
  }
}
