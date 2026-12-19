defmodule SafiraWeb.Landing.SpeakersLive.Components.Speakers do
  @moduledoc """
  Speakers component.
  """
  use SafiraWeb, :component

  import SafiraWeb.Landing.Components.DaySelector
  import SafiraWeb.Landing.SpeakersLive.Components.{Carousel, SpeakerDetails}

  attr :days, :list, required: true
  attr :date, Date, required: true
  attr :entries, :list, required: true, doc: "list of `%{speaker: _, activity: _}`"
  attr :selected_index, :integer, required: true
  attr :schedule_enabled?, :boolean, default: false
  attr :class, :any, default: nil

  def speakers(assigns) do
    assigns = assign(assigns, :selected, Enum.at(assigns.entries, assigns.selected_index))

    ~H"""
    <div class={["flex flex-col gap-6 md:flex-row md:gap-10", @class]}>
      <.day_selector
        days={@days}
        selected={@date}
        class="relative z-10 shrink-0 md:w-20"
      />

      <div class="min-w-0 flex-1">
        <%= if @selected do %>
          <.carousel date={@date} entries={@entries} selected_index={@selected_index} />
          <.speaker_details
            class="mt-6"
            speaker={@selected.speaker}
            activity={@selected.activity}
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
