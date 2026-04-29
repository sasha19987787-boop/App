// app/javascript/controllers/pagination_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button"]

  checkScroll() {
    const rect = this.buttonTarget.getBoundingClientRect()
    // Если кнопка появилась в видимой части экрана
    if (rect.top <= window.innerHeight) {
      this.buttonTarget.click() // Нажимаем программно
      this.buttonTarget.innerText = "Loading..."
      this.buttonTarget.disabled = true // Чтобы не спамить запросами
    }
  }
}