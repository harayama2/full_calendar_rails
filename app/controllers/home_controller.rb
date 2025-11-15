class HomeController < ApplicationController
  def index
    # サンプル
    @options = {
      initialView: "timeGridWeek",
      headerToolbar: {
        left: "prev,next today",
        center: "title",
        right: "timeGridWeek,timeGridDay,listWeek"
      },
      editable: true,
      selectable: true,
      nowIndicator: true,
      events: [
        { title: "Event 1", start: Date.today.to_s + "T10:00:00", end: Date.today.to_s + "T12:00:00" },
        { title: "Event 2", start: (Date.today + 1).to_s + "T13:00:00", end: (Date.today + 1).to_s + "T15:00:00" }
      ]
    }
  end
end
