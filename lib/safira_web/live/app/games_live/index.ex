defmodule SafiraWeb.App.GamesLive.Index do
  use SafiraWeb, :app_view

  alias Safira.Minigames

  import SafiraWeb.App.GamesLive.Components.GameCard

  @games [
    %{
      name: "Lucky Wheel",
      icon: "wheel.svg",
      path: "wheel",
      desc: "Spin the wheel and win exciting prizes",
      active_check: &Minigames.wheel_active?/0
    },
    %{
      name: "Slots",
      icon: "slots.svg",
      path: "slots",
      desc: "Test your luck with classic slot machines",
      active_check: &Minigames.slots_active?/0
    },
    %{
      name: "Coin Flip",
      icon: "coin-flip.svg",
      path: "coin_flip",
      desc: "Heads or tails? Make your choice against other users",
      active_check: &Minigames.coin_flip_active?/0
    },
    %{
      name: "Scratch Card",
      icon: "scratch_card.svg",
      path: "scratch_card",
      desc: "Scratch scratch scratch, and reveal your fortune",
      active_check: &Minigames.scratch_card_active?/0
    }
  ]

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket) do
      Minigames.subscribe_to_wheel_config_update("is_active")
      Minigames.subscribe_to_slots_config_update("is_active")
      Minigames.subscribe_to_coin_flip_config_update("is_active")
      Minigames.subscribe_to_scratch_card_config_update("is_active")
    end

    {:ok,
     socket
     |> assign(current_page: :games)
     |> assign_games()}
  end

  @impl true
  def handle_info({"is_active", _}, socket) do
    {:noreply, assign_games(socket)}
  end

  defp assign_games(socket) do
    assign(socket, games: Enum.map(@games, &Map.put(&1, :active?, &1.active_check.())))
  end
end
