defmodule SafiraWeb.App.GamesLive.SlotsLive.Components.PaytableModal do
  @moduledoc """
  Slots paytable modal component that shows winning combinations
  """

  use SafiraWeb, :component

  import SafiraWeb.App.GamesLive.Components.Paytable

  alias Safira.Minigames
  alias Safira.Uploaders.SlotsReelIcon

  attr :id, :string, required: true
  attr :show, :boolean, default: false
  attr :wrapper_class, :string, default: ""
  attr :on_cancel, JS, default: %JS{}

  def paytable_modal(assigns) do
    paylines = Minigames.list_slots_paylines()
    reel_icons = Minigames.list_slots_reel_icons()

    reel_icons_map = %{
      0 => index_icons_by_position(sort_reel_icons(reel_icons, :reel_0_index), :reel_0_index),
      1 => index_icons_by_position(sort_reel_icons(reel_icons, :reel_1_index), :reel_1_index),
      2 => index_icons_by_position(sort_reel_icons(reel_icons, :reel_2_index), :reel_2_index)
    }

    assigns =
      assign(assigns,
        paylines_by_multiplier: group_paylines_by_multiplier(paylines),
        reel_icons_map: reel_icons_map
      )

    ~H"""
    <.paytable
      id={@id}
      show={@show}
      on_cancel={@on_cancel}
      wrapper_class={@wrapper_class}
      phx-hook="PaytableModal"
    >
      <.paytable_row
        :for={{paytable, paylines} <- @paylines_by_multiplier}
        title={multiplier_title(paytable.multiplier)}
        probability={paytable.probability}
      >
        <div class="payline-group">
          <div
            :for={{payline, idx} <- Enum.with_index(paylines)}
            class={["flex items-center justify-center gap-2 payline-item", idx != 0 && "hidden"]}
          >
            <.paytable_symbol :for={icon <- payline_icons(payline, @reel_icons_map)}>
              <span :if={icon == :any} class="font-pixel text-3xl font-semibold">ANY</span>
              <img
                :if={is_map(icon)}
                src={SlotsReelIcon.url({icon.image, icon}, :original, signed: true)}
                class="w-full h-full object-cover"
                alt="Slot icon"
              />
            </.paytable_symbol>
          </div>
        </div>
      </.paytable_row>
    </.paytable>
    """
  end

  defp payline_icons(payline, reel_icons_map) do
    [payline.position_0, payline.position_1, payline.position_2]
    |> Enum.with_index()
    |> Enum.map(fn
      {nil, _} -> :any
      {position, reel_idx} -> reel_icons_map[reel_idx][position]
    end)
  end

  defp multiplier_title(1), do: gettext("Refund")

  defp multiplier_title(multiplier),
    do: gettext("%{multiplier}x Multiplier", multiplier: multiplier)

  defp sort_reel_icons(icons, reel_field) do
    icons
    |> Enum.filter(&(Map.get(&1, reel_field) != -1))
    |> Enum.sort_by(&Map.get(&1, reel_field))
  end

  defp index_icons_by_position(icons, field) do
    Enum.reduce(icons, %{}, fn icon, acc ->
      Map.put(acc, Map.get(icon, field), icon)
    end)
  end

  defp group_paylines_by_multiplier(paylines) do
    paylines
    |> Enum.group_by(& &1.paytable_id)
    |> Enum.map(fn {paytable_id, paylines} ->
      paytable = Minigames.get_slots_paytable!(paytable_id)
      {paytable, paylines}
    end)
    |> Enum.sort_by(fn {paytable, _} -> paytable.multiplier end, :desc)
  end
end
