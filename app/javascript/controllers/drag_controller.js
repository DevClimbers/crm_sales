import { Controller } from "@hotwired/stimulus"
import Sortable from "sortablejs"

export default class extends Controller {
  static values = { stageId: Number }

  connect() {
    this.sortable = new Sortable(this.element, {
      group:          "pipeline",
      animation:      200,
      ghostClass:     "opacity-30",
      chosenClass:    "scale-105",
      dragClass:      "shadow-xl",
      forceFallback:  false,
      onEnd:          this.onEnd.bind(this)
    })
  }

  disconnect() {
    this.sortable.destroy()
  }

  onEnd(event) {
    const prospectId = event.item.dataset.prospectId
    const stageId    = event.to.dataset.dragStageIdValue

    fetch(`/prospects/${prospectId}`, {
      method:  "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("[name=csrf-token]").content
      },
      body: JSON.stringify({ prospect: { pipeline_stage_id: stageId } })
    })
  }
}
