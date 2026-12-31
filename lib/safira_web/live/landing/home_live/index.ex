defmodule SafiraWeb.Landing.HomeLive.Index do
  alias Safira.Companies
  use SafiraWeb, :landing_view

  import SafiraWeb.Landing.Components.Overlay
  import SafiraWeb.Landing.HomeLive.Components.{About, Hero, Sponsors, Speakers}

  alias Safira.{Activities, Event}

  @min_highlighted_speakers 3

  @impl true
  def mount(_params, _session, socket) do
    speakers =
      if Event.get_feature_flag("speakers_enabled"),
        do: Enum.shuffle(Activities.list_highlighted_speakers()),
        else: []

    tiers =
      if Event.get_feature_flag("sponsors_enabled"),
        do: Companies.list_tiers_with_companies(),
        else: []

    {:ok,
     socket
     |> assign(:current_page, :home)
     |> assign(:tiers, tiers)
     |> assign(:event_start_date, Event.get_event_start_date())
     |> assign(:event_end_date, Event.get_event_end_date())
     |> assign(:speakers, speakers)
     |> assign(:has_enough_speakers?, length(speakers) >= @min_highlighted_speakers)
     |> assign(:has_sponsors?, tiers != [])
     |> assign(
       :has_schedule?,
       Event.get_feature_flag("schedule_enabled") and Activities.get_activities_count() > 0
     )}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, socket |> assign(:params, params)}
  end

  @impl true
  def handle_info({:update_flash, {flash_type, msg}}, socket) do
    {:noreply, put_flash(socket, flash_type, msg)}
  end
end
