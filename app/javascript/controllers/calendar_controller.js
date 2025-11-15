import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "output" ]
  static values = {
    options: { type: Object, default: {initialView: 'dayGridMonth'} }
  }

  connect() {
    this.init(this.optionsValue);
    this.calendar.render();
  }

  init(options) {
    this.calendar = new FullCalendar.Calendar(this.outputTarget, options);
  }
}
