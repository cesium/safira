defmodule SafiraWeb.App.GamesLive.ScratchCardLive.Components.PaytableModal do
  @moduledoc """
  ScratchCard paytable modal component that shows winning patterns
  """

  use SafiraWeb, :component

  import SafiraWeb.App.GamesLive.Components.Paytable

  alias Safira.Minigames
  alias Safira.Uploaders.ScratchCardSymbols

  attr :id, :string, required: true
  attr :show, :boolean, default: false
  attr :wrapper_class, :string, default: ""
  attr :on_cancel, JS, default: %JS{}

  def paytable_modal(assigns) do
    assigns = assign(assigns, drops: Minigames.list_scratch_card_drops())

    ~H"""
    <.paytable id={@id} show={@show} on_cancel={@on_cancel} wrapper_class={@wrapper_class}>
      <.paytable_row
        :for={drop <- @drops}
        title={get_prize_name(drop)}
        probability={drop.probability}
      >
        <div class="flex items-center justify-center gap-2">
          <.paytable_symbol :for={_ <- 1..3}>
            <img
              src={
                ScratchCardSymbols.url(
                  {drop.scratch_card_symbol.image, drop.scratch_card_symbol},
                  :original,
                  signed: true
                )
              }
              class="w-full h-full object-cover"
              alt="Scratch card symbol"
            />
          </.paytable_symbol>
        </div>
      </.paytable_row>
    </.paytable>
    """
  end

  defp get_prize_name(drop) do
    case Minigames.get_drop_type(drop) do
      :tokens -> "#{drop.tokens} Tokens"
      :badge -> "'#{drop.badge.name}' Badge"
      :entries -> "#{drop.entries} Entries"
      :prize -> drop.prize.name
      _ -> "Scratchcard Prize"
    end
  end
end
