import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
  }

  highlight(event) {
    event.currentTarget.style.backgroundColor = "#fffbcc"
  }
}