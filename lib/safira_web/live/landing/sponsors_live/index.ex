defmodule SafiraWeb.Landing.SponsorsLive.Index do
  use SafiraWeb, :landing_view

  import SafiraWeb.Landing.SponsorsLive.Components.Sponsors

  alias Safira.Companies

  on_mount {SafiraWeb.VerifyFeatureFlag, "sponsors_enabled"}

  @impl true
  def mount(_params, _session, socket) do
    tiers =
      Companies.list_tiers_with_companies()
      |> Enum.reject(&(&1.companies == []))
      |> Enum.map(fn tier -> %{tier | companies: Enum.sort_by(tier.companies, & &1.name)} end)

    {:ok,
     socket
     |> assign(:current_page, :sponsors)
     |> assign(:tiers, tiers)}
  end
end
