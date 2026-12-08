defmodule SafiraWeb.Landing.FAQLive.Index do
  use SafiraWeb, :landing_view

  alias Safira.Event
  import SafiraWeb.Landing.FAQLive.Components.{Faq, FindUs, Countdown, UsefulInfo}

  on_mount {SafiraWeb.VerifyFeatureFlag, "faqs_enabled"}

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:current_page, :faqs)
     |> assign(:event_start_date, Event.get_event_start_date())
     |> stream(:faqs, Event.list_faqs())}
  end
end
