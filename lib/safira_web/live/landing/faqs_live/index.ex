defmodule SafiraWeb.Landing.FAQLive.Index do
  use SafiraWeb, :landing_view

  alias Safira.Event

  import SafiraWeb.Landing.FAQLive.Components.{
    Faq,
    FindUs,
    Countdown,
    UsefulInfo
  }

  alias SafiraWeb.Landing.FAQLive.Components.SurvivalGuideSections

  on_mount {SafiraWeb.VerifyFeatureFlag, "faqs_enabled"}

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:current_page, :faqs)
     |> assign(:event_start_date, Event.get_event_start_date())
     |> assign(
       :survival_guide_sections,
       SurvivalGuideSections.load_sections()
     )
     |> assign(
       :general_regulation,
       File.read!(Path.join(:code.priv_dir(:safira), "static/docs/general_regulation.md"))
     )
     |> assign(
       :privacy_policy,
       File.read!(Path.join(:code.priv_dir(:safira), "static/docs/privacy_policy.md"))
     )
     |> stream(:faqs, Event.list_faqs())}
  end
end
