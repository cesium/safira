defmodule SafiraWeb.Landing.Components.DaySelector do
  @moduledoc """
  Event days selector component.
  """
  use SafiraWeb, :component

  attr :days, :list, required: true, doc: "list of `Date`s to show, in order"
  attr :selected, Date, required: true
  attr :patch, :fun, required: true, doc: "function that receives a day and returns its URL"

  def day_selector(assigns) do
    ~H"""
    <nav class="flex shrink-0 gap-3 md:w-30 md:flex-col md:gap-7">
      <div class="absolute inset-y-0 left-0 z-10 w-45 bg-linear-to-r from-black to-transparent max-md:hidden" />
      <.link
        :for={day <- @days}
        patch={@patch.(day)}
        aria-current={day == @selected && "date"}
        class={[
          "relative z-10 font-pixel-grid text-6xl text-white transition-opacity md:text-8xl md:leading-18",
          day != @selected && "opacity-30 hover:opacity-60"
        ]}
      >
        {day.day}
      </.link>
    </nav>
    """
  end
end
