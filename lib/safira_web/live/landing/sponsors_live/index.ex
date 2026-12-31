defmodule SafiraWeb.Landing.SponsorsLive.Index do
  use SafiraWeb, :landing_view

  import SafiraWeb.Landing.Components.SponsorTiers
  import SafiraWeb.Landing.SponsorsLive.Components.Sponsors

  alias Safira.Companies

  on_mount {SafiraWeb.VerifyFeatureFlag, "sponsors_enabled"}

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:current_page, :sponsors)
     |> assign(:tiers, Companies.list_tiers_with_companies())}
  end
end
