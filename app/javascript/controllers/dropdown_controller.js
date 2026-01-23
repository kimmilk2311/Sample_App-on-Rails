import { Controller } from "@hotwired/stimulus"
import { Dropdown } from "bootstrap"

export default class extends Controller {
  connect() {
    // Initialize Bootstrap dropdown on this element
    const dropdown = new Dropdown(this.element)
  }
}
