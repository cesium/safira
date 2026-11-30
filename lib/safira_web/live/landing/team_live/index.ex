defmodule SafiraWeb.Landing.TeamLive.Index do
  use SafiraWeb, :landing_view

  alias Safira.Teams
  import SafiraWeb.TeamMembercomponent

  on_mount {SafiraWeb.VerifyFeatureFlag, "team_enabled"}

  @impl true
  def mount(_params, _session, socket) do
    teams = Teams.list_teams(preloads: [:team_members])

    sorted_teams =
      Enum.map(teams, fn team ->
        %{
          team
          | name: translate_team_name(team.name),
            team_members: Enum.sort_by(team.team_members, & &1.name)
        }
      end)

    {:ok,
     socket
     |> assign(teams: sorted_teams)
     |> assign(:current_page, :team)}
  end

  defp translate_team_name("Organization"), do: gettext("Organization")
  defp translate_team_name("Technology"), do: gettext("Technology")
  defp translate_team_name("Design"), do: gettext("Design")
  defp translate_team_name("Communication"), do: gettext("Communication")
  defp translate_team_name("Program"), do: gettext("Program")
  defp translate_team_name("Sponsorships"), do: gettext("Sponsorships")
  defp translate_team_name("Entertainment"), do: gettext("Entertainment")
  defp translate_team_name("Logistics"), do: gettext("Logistics")
  defp translate_team_name(name), do: name
end
