defmodule SafiraWeb.App.GamesLive.Components.Paytable do
  @moduledoc """
  Shared layout for minigame paytable modals.
  """
  use SafiraWeb, :component

  attr :id, :string, required: true
  attr :show, :boolean, default: false
  attr :wrapper_class, :string, default: ""
  attr :on_cancel, JS, default: %JS{}

  attr :body_class, :string,
    default: "bg-primary w-full border border-light/10 ring-white p-8 pt-9"

  attr :rest, :global, doc: "attributes for the rows container, such as a hook"

  slot :inner_block, required: true

  def paytable(assigns) do
    ~H"""
    <.modal
      id={@id}
      show={@show}
      on_cancel={@on_cancel}
      wrapper_class={@wrapper_class}
      body_class={@body_class}
    >
      <h2 class="font-pixel uppercase text-3xl font-bold text-center mb-4 md:mb-8">
        {gettext("Paytable")}
      </h2>

      <div id={"#{@id}-content"} class="flex flex-col" {@rest}>
        {render_slot(@inner_block)}
      </div>
    </.modal>
    """
  end

  attr :title, :string, required: true
  attr :probability, :float, required: true

  slot :inner_block, required: true, doc: "the symbols of the winning combination"

  def paytable_row(assigns) do
    ~H"""
    <div class="flex flex-col md:flex-row justify-between items-center py-4 border-b-2 gap-4 border-light/5 last:border-0">
      <div class="flex flex-col gap-1 items-center md:items-start">
        <h3 class="font-pixel text-lg md:text-xl font-semibold uppercase">{@title}</h3>
        <p class="text-sm text-light/50 self-start">
          {gettext("Probability: %{probability}%",
            probability: Float.round(@probability * 100, 4)
          )}
        </p>
      </div>

      {render_slot(@inner_block)}
    </div>
    """
  end

  slot :inner_block, required: true

  def paytable_symbol(assigns) do
    ~H"""
    <div class="size-14 sm:size-16 overflow-hidden flex items-center justify-center">
      {render_slot(@inner_block)}
    </div>
    """
  end
end
