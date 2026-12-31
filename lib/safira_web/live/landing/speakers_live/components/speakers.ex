defmodule SafiraWeb.Landing.SpeakersLive.Components.Speakers do
  @moduledoc """
  Speakers component.
  """
  use SafiraWeb, :component

  import SafiraWeb.Landing.Components.DaySelector
  import SafiraWeb.Landing.SpeakersLive.Components.{Carousel, SpeakerDetails}

  attr :days, :list, required: true
  attr :date, Date, required: true
  attr :speakers, :list, required: true
  attr :selected_index, :integer, required: true
  attr :schedule_enabled?, :boolean, default: false

  def speakers(assigns) do
    assigns = assign(assigns, :selected, Enum.at(assigns.speakers, assigns.selected_index))

    ~H"""
    <div class="mt-10 flex flex-col gap-6 md:mt-12 md:flex-row md:gap-0">
      <.day_selector
        days={@days}
        selected={@date}
        patch={&~p"/speakers?date=#{Date.to_iso8601(&1)}"}
      />

      <div class="min-w-0 flex-1">
        <%= if @selected do %>
          <.carousel date={@date} speakers={@speakers} selected_index={@selected_index} />
          <.speaker_details
            speaker={@selected}
            schedule_enabled?={@schedule_enabled?}
          />
        <% else %>
          <p class="py-16 font-geist font-light text-light-muted">
            {gettext("There are no speakers on this day yet.")}
          </p>
        <% end %>
      </div>
    </div>
    """
  end
end
