defmodule SafiraWeb.Landing.SponsorsLive.Components.Sponsors do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Button
  import SafiraWeb.Landing.Components.SponsorTiers

  alias Safira.Uploaders
  alias SafiraWeb.Config

  attr :tiers, :list, required: true

  def tier_menu(assigns) do
    ~H"""
    <nav
      id="sponsors-tier-menu"
      phx-hook="ScrollSpy"
      class="fixed inset-x-4 bottom-4 z-30 mx-auto flex h-11.25 w-fit overflow-x-auto scrollbar-hide bg-gray-landing p-1.25 select-none lg:bottom-25"
    >
      <.menu_tab
        :for={{tier, index} <- Enum.with_index(@tiers)}
        section_id={tier_id(tier)}
        active={index == 0}
        class={tab_class(tier_kind(tier))}
      >
        <span>{tier.name} <span class="max-sm:hidden">{gettext("Sponsors")}</span></span>
      </.menu_tab>
      <.menu_tab
        section_id="partners"
        active={@tiers == []}
        class="data-active:from-blue-landing data-active:to-blue-landing-dark"
      >
        {gettext("Partners")}
      </.menu_tab>
    </nav>
    """
  end

  attr :section_id, :string, required: true
  attr :active, :boolean, default: false
  attr :class, :string, required: true
  slot :inner_block, required: true

  defp menu_tab(assigns) do
    ~H"""
    <.link
      id={"sponsors-tier-menu-#{@section_id}"}
      href={"##{@section_id}"}
      data-active={@active}
      phx-mounted={JS.ignore_attributes(["data-active"])}
      class={[
        "flex h-8.75 shrink-0 items-center px-2.5 pt-1.5 pb-1.25 font-pixel text-base uppercase text-white whitespace-nowrap opacity-70 transition-opacity hover:opacity-100 sm:px-3.75",
        "data-active:bg-linear-to-b data-active:opacity-100",
        @class
      ]}
    >
      {render_slot(@inner_block)}
    </.link>
    """
  end

  attr :tier, :map, required: true

  def sponsors_section(assigns) do
    ~H"""
    <.tier_section
      tier={@tier}
      id={tier_id(@tier)}
      class="scroll-mt-10 flex-col lg:flex-row"
      panel_class="h-40 w-full px-6 text-3xl md:px-7.5 lg:h-62.5 lg:w-66"
    >
      <div class="grid flex-1 grid-cols-1 gap-x-5 gap-y-7.5 px-6 pb-7.5 md:grid-cols-2 md:px-7.5 lg:py-7.5 lg:pl-0 lg:pr-5 xl:grid-cols-3">
        <.sponsor_card :for={sponsor <- @tier.companies} sponsor={sponsor} tier={@tier} />
      </div>
    </.tier_section>
    """
  end

  attr :sponsor, :map, required: true
  attr :tier, :map, required: true

  defp sponsor_card(assigns) do
    ~H"""
    <div class="row-span-4 grid grid-rows-subgrid gap-y-2.5">
      <div class={[
        "mb-4.5 flex items-center",
        logo_class(tier_kind(@tier)),
        !@sponsor.logo && "max-md:hidden"
      ]}>
        <img
          :if={@sponsor.logo}
          src={Uploaders.Company.url({@sponsor.logo, @sponsor}, :original, signed: true)}
          alt={@sponsor.name}
          class="max-h-full max-w-full object-contain object-left"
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
        class="!m-0 place-self-start md:row-start-4"
        title_class="text-base"
      />
    </div>
    """
  end

  def partners(assigns) do
    assigns = assign(assigns, :partners, Config.event_partners())

    ~H"""
    <section id="partners" class="scroll-mt-10 overflow-hidden bg-blue-landing-darker pb-20">
      <div class="relative mx-auto h-50 w-full max-w-132.5">
        <img
          src="/images/sponsors/partners-metaballs.webp"
          alt=""
          class="pointer-events-none absolute inset-0 size-full object-cover select-none"
        />
        <.partners_heading class="relative pt-16 text-center text-3xl" />
      </div>
      <div class="flex flex-wrap items-center justify-center gap-x-32 gap-y-10 px-7.5">
        <.link
          :for={partner <- @partners}
          href={partner.url}
          target="_blank"
          rel="noreferrer"
          class="opacity-90 transition-opacity hover:opacity-100"
        >
          <img
            src={"/images/partners/#{partner.logo}"}
            alt={partner.name}
            class={partner_logo_size(partner.logo)}
          />
        </.link>
      </div>
    </section>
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

  defp tier_id(tier), do: tier.name |> String.downcase() |> String.replace(~r/\W+/, "-")

  defp host(url) do
    case URI.parse(url) do
      %URI{host: host} when is_binary(host) -> String.replace_prefix(host, "www.", "")
      _ -> url
    end
  end

  defp logo_class(:gold), do: "h-25 w-50"
  defp logo_class(_), do: "size-25"

  defp partner_logo_size("eeum.svg"), do: "h-45 w-50"
  defp partner_logo_size("ipdj.svg"), do: "h-48 w-36"
  defp partner_logo_size("wumrm.svg"), do: "h-52 w-38"
  defp partner_logo_size(_), do: "h-45 w-auto"

  defp tab_class(:gold), do: "data-active:from-gold data-active:to-gold-shade"
  defp tab_class(:silver), do: "data-active:from-silver data-active:to-silver-shade"
  defp tab_class(:bronze), do: "data-active:from-bronze data-active:to-bronze-shade"
end
