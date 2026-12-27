defmodule SafiraWeb.Landing.SpeakersLive.Index do
  use SafiraWeb, :landing_view

  import SafiraWeb.Landing.SpeakersLive.Components.Speakers

  alias Safira.{Activities, Event}

  on_mount {SafiraWeb.VerifyFeatureFlag, "speakers_enabled"}

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:days, Event.list_event_dates())
     |> assign(:schedule_enabled?, Event.get_feature_flag("schedule_enabled"))
     |> assign(:current_page, :speakers)}
  end

  @impl true
  def handle_params(params, _url, socket) do
    date = fetch_date(params, socket.assigns.days)
    speakers = Activities.list_daily_speakers(date)

    {:noreply,
     socket
     |> assign(:date, date)
     |> assign(:speakers, speakers)
     |> assign(
       :selected_index,
       Enum.find_index(speakers, &(&1.id == params["speaker_id"])) || 0
     )}
  end

  defp fetch_date(params, [first_day | _] = days) do
    with day when is_binary(day) <- Map.get(params, "date"),
         {:ok, date} <- Date.from_iso8601(day),
         true <- date in days do
      date
    else
      _ -> first_day
    end
  end
end
