defmodule SafiraWeb.App.GamesLive.WheelLive.Components.Wheel do
  @moduledoc """
  Lucky wheel component.
  """
  use SafiraWeb, :component

  attr :slices, :integer, default: 10

  def wheel(assigns) do
    ~H"""
    <div class="m-auto mt-8 h-72 w-72 xs:h-80 xs:w-80 sm:h-96 sm:w-96">
      <div id="wheel-container" phx-hook="Wheel" class="relative h-full w-full">
        <div class="ring-white/20 ring-4 h-full w-full rounded-full">
          <div
            id="wheel"
            class="h-full w-full rounded-full drop-shadow-[0_0px_10px_rgba(0,0,0,0.7)]"
            style={slices_background(@slices)}
          >
          </div>
        </div>
        <div
          id="arrow"
          class="absolute top-0 flex h-full w-full select-none flex-wrap content-center justify-center"
        >
          <img class="mb-5 h-12 w-12" src={~p"/images/wheel-arrow.svg"} />
        </div>
      </div>
    </div>
    """
  end

  defp slices_background(slices) do
    slice = 360 / slices

    "background: repeating-conic-gradient(color-mix(in srgb, var(--color-blue-landing) 25%, var(--color-blue-landing-dark)) 0deg #{slice}deg, var(--color-blue-landing-dark) #{slice}deg #{2 * slice}deg);"
  end
end
