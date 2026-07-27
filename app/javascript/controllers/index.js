// Stimulus auto-loader — imports and registers all controllers in app/javascript/controllers
import { application } from "./application_controller"

import ThemeController from "./theme_controller"
application.register("theme", ThemeController)
