defmodule SafiraWeb.Components.SearchBar do
  @moduledoc """
  Search bar component.
  """
  use SafiraWeb, :component

  attr :name, :string, default: "search_bar"
  attr :value, :string, default: ""
  attr :placeholder, :string, default: nil
  attr :event, :string, default: "search"

  def search_bar(assigns) do
    ~H"""
    <form
      phx-change={@event}
      phx-submit={@event}
      class="flex items-center gap-1 bg-light/5 px-3 border-2 border-white/20"
    >
      <.icon name="hero-magnifying-glass" class="h-5 w-5" />
      <input
        type="search"
        name={@name}
        value={@value}
        placeholder={@placeholder || gettext("Search")}
        phx-debounce="300"
        class="bg-transparent border-none focus:outline-none focus:ring-0 focus:border-none w-fit font-terminal"
      />
    </form>
    """
  end
end
