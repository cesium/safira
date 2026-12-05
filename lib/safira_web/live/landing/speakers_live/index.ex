defmodule SafiraWeb.Landing.SpeakersLive.Index do
  use SafiraWeb, :landing_view

  import SafiraWeb.Landing.SpeakersLive.Components.Speakers

  alias Safira.{Activities, Event}

  on_mount {SafiraWeb.VerifyFeatureFlag, "speakers_enabled"}

  @impl true
  def mount(_params, _session, socket) do
    start_date = Event.get_event_start_date()
    end_date = Event.get_event_end_date()

    {:ok,
     socket
     |> assign(:days, Date.range(start_date, end_date) |> Enum.to_list())
     |> assign(:schedule_enabled?, Event.get_feature_flag("schedule_enabled"))
     |> assign(:current_page, :speakers)}
  end

  @impl true
  def handle_params(params, _url, socket) do
    date = fetch_date(params, socket.assigns.days)
    entries = Activities.list_daily_speakers(date)

    {:noreply,
     socket
     |> assign(:date, date)
     |> assign(:entries, entries)
     |> assign(:selected_index, selected_index(entries, params))}
  end

  defp day_path(date), do: ~p"/speakers?#{[date: Date.to_iso8601(date)]}"

  defp entry_path(date, speaker, activity) do
    ~p"/speakers?#{[date: Date.to_iso8601(date), speaker_id: speaker.id, activity_id: activity.id]}"
  end

  defp schedule_path(activity) do
    ~p"/schedule?#{[date: Date.to_iso8601(activity.date)]}" <> "##{activity.id}"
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

  defp selected_index(entries, params) do
    speaker_id = Map.get(params, "speaker_id")
    activity_id = Map.get(params, "activity_id")

    Enum.find_index(entries, fn %{speaker: s, activity: a} ->
      s.id == speaker_id and (is_nil(activity_id) or a.id == activity_id)
    end) || 0
  end
end
