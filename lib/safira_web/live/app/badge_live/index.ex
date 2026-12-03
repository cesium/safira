defmodule SafiraWeb.App.BadgeLive.Index do
  use SafiraWeb, :app_view

  alias Safira.Contest
  import SafiraWeb.App.BadgeLive.Components.BadgeFilter
  import SafiraWeb.Components.Badge
  import SafiraWeb.Components.SearchBar

  @badge_page_size 36

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket) do
      Contest.subscribe_to_attendee_redeems_update(socket.assigns.current_user.attendee.id)
    end

    socket =
      socket
      |> assign(:current_page, :badges)
      |> assign(:selection, :all)
      |> assign(:search_query, "")
      |> assign(:badges_page, 0)
      |> assign(:badges_has_more, true)
      |> stream(:badges, [])

    {:ok, load_badges(socket, 1, reset: true)}
  end

  @impl true
  def handle_event("set-selection", %{"selection" => selection}, socket)
      when selection in ["all", "redeemed"] do
    {:noreply,
     socket
     |> assign(:selection, String.to_existing_atom(selection))
     |> load_badges(1, reset: true)}
  end

  def handle_event("set-selection", _, socket) do
    {:noreply, socket}
  end

  def handle_event("update-search", %{"badge_search" => search_term}, socket) do
    {:noreply,
     socket
     |> assign(:search_query, String.trim(search_term))
     |> load_badges(1, reset: true)}
  end

  def handle_event("load-more-badges", _, socket) do
    {:noreply, load_badges(socket, socket.assigns.badges_page + 1, at: -1)}
  end

  @impl true
  def handle_info(redeem, socket) do
    {:noreply,
     socket
     |> stream_delete(:badges, redeem.badge)
     |> stream_insert(:badges, Map.put(redeem.badge, :redeemed_at, redeem.inserted_at), at: 0)}
  end

  defp load_badges(socket, page, stream_opts) do
    attendee_id = socket.assigns.current_user.attendee.id
    only_owned = socket.assigns.selection == :redeemed

    case Contest.list_attendee_badgedex_badges(
           attendee_id,
           badges_params(page, socket.assigns.search_query),
           only_owned
         ) do
      {:ok, {badges, meta}} ->
        socket
        |> stream(:badges, badges, stream_opts)
        |> assign(:badges_page, page)
        |> assign(:badges_has_more, meta.has_next_page?)

      {:error, _meta} ->
        assign(socket, :badges_has_more, false)
    end
  end

  defp badges_params(page, search_query) do
    params = %{page: page, page_size: @badge_page_size}

    if search_query == "" do
      params
    else
      Map.put(params, :filters, [%{field: :name, op: :ilike_and, value: search_query}])
    end
  end
end
