defmodule SafiraWeb.Backoffice.MinigamesLive.Show do
  use SafiraWeb, :backoffice_view

  alias Safira.Inventory

  import SafiraWeb.Helpers
  import SafiraWeb.Components.Table
  import SafiraWeb.Components.TableSearch

  on_mount {SafiraWeb.StaffRoles, show: %{"minigames" => ["show"]}}

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, :current_page, :minigames)}
  end

  @impl true
  def handle_params(params, _url, socket) do
    case Inventory.list_prize_items(params) do
      {:ok, {items, meta}} ->
        {:noreply,
         socket
         |> assign(:meta, meta)
         |> assign(:params, params)
         |> stream(:items, items, reset: true)}

      {:error, _} ->
        {:noreply, socket}
    end
  end
end
