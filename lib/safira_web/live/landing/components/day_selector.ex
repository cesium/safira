defmodule SafiraWeb.Landing.Components.DaySelector do
  @moduledoc """
  Event days selector component.
  """
  use SafiraWeb, :component

  attr :days, :list, required: true, doc: "list of `Date`s to show, in order"
  attr :selected, Date, required: true
  attr :class, :any, default: nil

  def day_selector(assigns) do
    ~H"""
    <nav
      aria-label={gettext("Event days")}
      class={["flex gap-6 md:flex-col md:gap-0", @class]}
    >
      <.day
        :for={day <- @days}
        day={day}
        selected={day == @selected}
        patch={~p"/speakers?#{[date: Date.to_iso8601(day)]}"}
      />
    </nav>
    """
  end

  attr :day, Date, required: true
  attr :selected, :boolean, default: false
  attr :patch, :string, required: true

  defp day(assigns) do
    ~H"""
    <.link
      patch={@patch}
      aria-current={@selected && "date"}
      aria-label={Timex.format!(@day, "{D} {Mshort}")}
      class={[
        "font-pixel-grid text-6xl leading-none text-white transition-opacity md:text-8xl",
        !@selected && "opacity-30 hover:opacity-60"
      ]}
    >
      {@day.day}
    </.link>
    """
  end
end
