// Stimulus application — initializes controllers from app/javascript/controllers
import { Application } from "@hotwired/stimulus"

const application = Application.start()
application.debug = false
window.Stimulus = application
export { application }
