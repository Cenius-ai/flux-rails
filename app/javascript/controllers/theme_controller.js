// Theme controller — toggles light/dark mode, persists in localStorage
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["icon"]

  connect() {
    this.applyStoredTheme()
  }

  toggle() {
    const current = document.documentElement.classList.contains("dark") ? "dark" : "light"
    const next = current === "dark" ? "light" : "dark"
    this.setTheme(next)
  }

  applyStoredTheme() {
    const stored = localStorage.getItem("flux-theme")
    if (stored === "dark") {
      this.setTheme("dark")
    } else if (stored === "light") {
      this.setTheme("light")
    } else {
      // No stored preference — use OS preference
      if (window.matchMedia("(prefers-color-scheme: dark)").matches) {
        this.setTheme("dark")
      }
    }
  }

  setTheme(theme) {
    if (theme === "dark") {
      document.documentElement.classList.add("dark")
    } else {
      document.documentElement.classList.remove("dark")
    }
    localStorage.setItem("flux-theme", theme)
    this.updateIcon(theme)
  }

  updateIcon(theme) {
    if (this.hasIconTarget) {
      this.iconTarget.textContent = theme === "dark" ? "☀️" : "🌙"
    }
  }
}
