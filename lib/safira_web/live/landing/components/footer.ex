defmodule SafiraWeb.Landing.Components.Footer do
  @moduledoc """
  Footer component.
  """
  use SafiraWeb, :component
  import SafiraWeb.Landing.Components.{Overlay, Socials}

  alias Safira.Event

  def footer(assigns) do
    ~H"""
    <.overlay fade={:out}>
      <footer class="relative flex min-h-95 flex-col justify-start px-6.5 md:px-15">
        <div class="grid grid-cols-2 lg:flex lg:justify-between lg:items-start lg:pr-28 gap-16 pt-10 pb-38 lg:pb-10">
          <div class="flex col-span-2 lg:col-span-1 justify-center select-none items-start gap-4">
            <img
              src="/images/sei-logo.svg"
              width={100}
              height={100}
              alt="SEI Logo"
              class="w-24 md:w-28 h-auto shrink-0"
            />
            <div class="flex flex-col">
              <p class="text-white font-regular  font-pixel lg:flex-1">
                Semana da <br /> Engenharia <br /> Informática
              </p>
              <p class="text-white font-pixel-grid">2027</p>
            </div>
          </div>

          <div class="font-geist">
            <p class="text-white font-medium mb-2 lext-lg ">Find us</p>
            <div class="flex flex-col">
              <.socials />
            </div>
          </div>
          <%= for {group, _group_idx} <- Enum.with_index(footer_groups()) do %>
            <div class="font-geist">
              <p class="text-white font-light mb-2 text-lg">{group.title}</p>
              <%= for {link, _link_idx} <- Enum.with_index(group.links) do %>
                <.link href={link.url} class="block w-full hover:underline text-left mb-2 text-sm">
                  {link.title}
                </.link>
              <% end %>
            </div>
          <% end %>
        </div>
      </footer>
    </.overlay>
    """
  end

  defp footer_groups do
    [
      %{
        title: "Event",
        links: [
          %{title: "Homepage", url: ~p"/", enabled: true},
          %{
            title: "Schedule",
            url: ~p"/schedule",
            enabled: Event.get_feature_flag!("schedule_enabled")
          },
          %{
            title: "Speakers",
            url: ~p"/speakers",
            enabled: Event.get_feature_flag!("speakers_enabled")
          },
          %{
            title: "Sponsors",
            # TODO: needs changes when implemented
            url: "/sponsors",
            enabled: false
          },
          %{
            title: "Challenges",
            url: ~p"/challenges",
            enabled: Event.get_feature_flag!("challenges_enabled")
          }
        ]
      },
      %{
        title: "Information",
        links: [
          %{title: "Team", url: ~p"/team", enabled: Event.get_feature_flag!("team_enabled")},
          %{
            title: "Info & Help",
            url: ~p"/faqs",
            enabled: Event.get_feature_flag!("faqs_enabled")
          },
          %{
            title: "General Regulation",
            url: "/docs/regulation.pdf",
            enabled: Event.get_feature_flag!("general_regulation_enabled")
          },
          %{
            title: "Survival Guide",
            url: "/docs/survival-guide.pdf",
            enabled: Event.get_feature_flag!("survival_guide_enabled")
          },
          %{title: "Privacy Policy", url: "/docs/privacy_policy.pdf", enabled: true},
          %{title: "Previous Edition (SEI '25)", url: "https://2025.seium.org/", enabled: true}
        ]
      },
      %{
        title: "Interaction",
        links: [
          %{
            title: "App",
            url: ~p"/app",
            enabled: Event.get_feature_flag("login_enabled")
          },
          %{
            title: "Report a Problem",
            url: "https://cesium.link/f/safira-bugs",
            enabled: true
          }
        ]
      }
    ]
    |> Enum.map(fn group ->
      Map.update!(group, :links, fn links ->
        Enum.filter(links, & &1.enabled)
      end)
    end)
  end
end
