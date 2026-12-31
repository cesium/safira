defmodule SafiraWeb.Landing.SponsorsLive.Components.Sponsors do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Button
  import SafiraWeb.Landing.Components.SponsorTiers

  alias Safira.Uploaders

  attr :tiers, :list, required: true

  def tier_menu(assigns) do
    ~H"""
    <nav
      id="sponsors-tier-menu"
      phx-hook="ScrollSpy"
      class="fixed inset-x-6 bottom-23 z-40 mx-auto flex h-11.25 overflow-x-auto scrollbar-hide bg-gray-landing p-1.25 select-none transition-all duration-300 max-lg:in-has-data-menu-open:invisible max-lg:in-has-data-menu-open:opacity-0 sm:inset-x-4 sm:w-fit lg:bottom-25"
    >
      <span
        id="sponsors-tier-menu-indicator"
        data-indicator
        aria-hidden="true"
        phx-mounted={JS.ignore_attributes(["class", "style"])}
        class="absolute top-1.25 left-0 h-8.75 bg-linear-to-b transition-all duration-500 ease-[cubic-bezier(0.34,1.4,0.64,1)] motion-reduce:transition-none"
      />
      <.menu_tab
        :for={{tier, index} <- Enum.with_index(@tiers)}
        section_id={tier_id(tier)}
        active={index == 0}
        gradient={tab_gradient(tier_kind(tier))}
      >
        <span>{tier.name} <span class="max-sm:hidden">{gettext("Sponsors")}</span></span>
      </.menu_tab>
      <.menu_tab
        section_id="partners"
        active={@tiers == []}
        gradient="from-blue-landing to-blue-landing-dark"
      >
        {gettext("Partners")}
      </.menu_tab>
    </nav>
    """
  end

  attr :section_id, :string, required: true
  attr :active, :boolean, default: false
  attr :gradient, :string, required: true
  slot :inner_block, required: true

  defp menu_tab(assigns) do
    ~H"""
    <.link
      id={"sponsors-tier-menu-#{@section_id}"}
      href={"##{@section_id}"}
      data-active={@active}
      data-gradient={@gradient}
      phx-mounted={JS.ignore_attributes(["data-active"])}
      class="relative flex h-8.75 flex-1 items-center justify-center pt-1.5 pb-1.25 font-pixel text-sm uppercase text-white whitespace-nowrap opacity-70 transition-opacity hover:opacity-100 sm:flex-none sm:px-3.75 sm:text-base data-active:opacity-100"
    >
      {render_slot(@inner_block)}
    </.link>
    """
  end

  attr :sponsor, :map, required: true
  attr :tier, :map, required: true

  def sponsor_card(assigns) do
    ~H"""
    <div class="flex flex-col gap-2.5 md:row-span-4 md:grid md:grid-rows-subgrid">
      <div class={["mb-3.75", !@sponsor.logo && "max-md:hidden"]}>
        <img
          :if={@sponsor.logo}
          src={Uploaders.Company.url({@sponsor.logo, @sponsor}, :original)}
          alt={@sponsor.name}
          class={["object-contain object-bottom-left", logo_class(tier_kind(@tier))]}
        />
      </div>
      <h3 class="font-pixel text-2xl/normal text-white">{@sponsor.name}</h3>
      <p :if={@sponsor.description} class="font-geist text-base/normal font-light text-white">
        {@sponsor.description}
      </p>
      <.action_button
        :if={@sponsor.url}
        href={@sponsor.url}
        target="_blank"
        variant="softer"
        title={gettext("Go to %{host}", host: host(@sponsor.url))}
        icon="hero-link"
        class="m-0! place-self-start md:row-start-4 py-3!"
        title_class="text-base"
      />
    </div>
    """
  end

  def sponsor_us(assigns) do
    ~H"""
    <section class="mx-auto flex max-w-150 flex-col items-center gap-4 text-center">
      <h2 class="font-pixel text-3xl/tight text-white">
        {gettext("Your company can be on this list too")}
      </h2>
      <p class="font-geist text-base/normal font-light text-white">
        {gettext(
          "Contact us and join this event and all the talented students it brings together. We have a platform for you to take advantage of to find your brightest future employees."
        )}
      </p>
      <.action_button
        href="mailto:geral@seium.org"
        title={gettext("Sponsor us")}
        icon="hero-arrow-up-right"
        icon_pos="right"
        class="mt-2"
      />
    </section>
    """
  end

  def tier_id(tier), do: tier.name |> String.downcase() |> String.replace(~r/\W+/, "-")

  defp host(url) do
    case URI.parse(url) do
      %URI{host: host} when is_binary(host) -> String.replace_prefix(host, "www.", "")
      _ -> url
    end
  end

  defp logo_class(:gold), do: "max-h-25 w-50 md:h-25"
  defp logo_class(_), do: "max-h-20 w-40 md:h-20"

  defp tab_gradient(:gold), do: "from-gold to-gold-shade"
  defp tab_gradient(:silver), do: "from-silver to-silver-shade"
  defp tab_gradient(:bronze), do: "from-bronze to-bronze-shade"
end
