defmodule SafiraWeb.Landing.Components.Socials do
  @moduledoc """
  Event socials component.
  """
  use SafiraWeb, :component

  def socials(assigns) do
    ~H"""
    <ul class="flex flex-col justify-items-start">
      <li :for={link <- links()} class="flex items-center">
        <.link
          href={link.url}
          target="_blank"
          class="transition-colors duration-75 ease-in hover:text-accent flex flex-row gap-2 items-center text-left mb-2 text-sm"
        >
          <.icon name={link.icon} class="w-4 h-4" />
          <p>{link.name}</p>
        </.link>
      </li>
    </ul>
    """
  end

  defp links do
    [
      %{
        icon: "fa-brand-instagram",
        url: "https://instagram.com/sei.uminho",
        name: "Instagram"
      },
      %{
        icon: "fa-brand-linkedin-in",
        url: "https://linkedin.com/company/sei-cesium",
        name: "LinkedIn"
      },
      %{
        icon: "fa-brand-discord",
        url: "https://discord.gg/stUtCjsnHx",
        name: "Discord"
      },
      %{
        icon: "hero-envelope-solid",
        url: "mailto:geral@seium.org",
        name: "Email"
      }
    ]
  end
end
