defmodule SafiraWeb.App.BadgeLive.Components.BadgeFilter do
  @moduledoc false
  use SafiraWeb, :component

  attr :selection, :atom, required: true

  def badge_filter(assigns) do
    ~H"""
    <div class="relative grid grid-cols-2 w-60 border-2 border-white/20">
      <span class={get_indicator_classes(@selection)}></span>

      <button
        type="button"
        phx-click="set-selection"
        phx-value-selection="all"
        class={get_tab_classes(assigns.selection == :all)}
      >
        {gettext("All")}
      </button>

      <button
        type="button"
        phx-click="set-selection"
        phx-value-selection="redeemed"
        class={get_tab_classes(assigns.selection == :redeemed)}
      >
        {gettext("Mine")}
      </button>
    </div>
    """
  end

  defp get_indicator_classes(:all) do
    "absolute inset-y-0 left-0 w-1/2 border-b-2 border-accent bg-linear-to-t from-accent/30 to-accent/10 transition-transform duration-300 ease-out"
  end

  defp get_indicator_classes(:redeemed) do
    "absolute inset-y-0 left-0 w-1/2 border-b-2 border-accent bg-linear-to-t from-accent/30 to-accent/10 translate-x-full transition-transform duration-300 ease-out"
  end

  defp get_tab_classes(true) do
    "relative z-10 px-6 py-2 text-sm font-semibold uppercase text-white transition-colors duration-300"
  end

  defp get_tab_classes(false) do
    "relative z-10 px-6 py-2 text-sm font-semibold uppercase text-white/50 transition-colors duration-300 hover:text-white/70 cursor-pointer"
  end
end
