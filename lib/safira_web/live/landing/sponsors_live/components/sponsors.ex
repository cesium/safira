defmodule SafiraWeb.Landing.SponsorsLive.Components.Sponsors do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Button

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
        {tier.name} {gettext("Sponsors")}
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
        "flex h-8.75 shrink-0 items-center px-3.75 pt-1.5 pb-1.25 font-pixel text-base uppercase text-white whitespace-nowrap opacity-70 transition-opacity hover:opacity-100",
        "data-active:bg-linear-to-b data-active:opacity-100",
        @class
      ]}
    >
      {render_slot(@inner_block)}
    </.link>
    """
  end

  attr :tier, :map, required: true

  def tier_section(assigns) do
    assigns = assign(assigns, :theme, theme(tier_kind(assigns.tier)))

    ~H"""
    <section
      id={tier_id(@tier)}
      class={["scroll-mt-10 flex flex-col overflow-hidden lg:flex-row", @theme.bg]}
    >
      <div class="relative flex h-40 w-full shrink-0 items-center overflow-hidden px-7.5 lg:h-62.5 lg:w-66">
        <img
          src={@theme.glow}
          alt=""
          class={["pointer-events-none absolute max-w-none select-none", @theme.glow_class]}
        />
        <h2 class="relative font-pixel text-3xl uppercase text-white">
          <span class="block">{@tier.name}</span>
          <span class="block font-pixel-grid">{gettext("Sponsors")}</span>
        </h2>
      </div>
      <div class="grid flex-1 grid-cols-1 gap-x-5 gap-y-7.5 px-7.5 pb-7.5 md:grid-cols-2 lg:py-7.5 lg:pl-0 lg:pr-5 xl:grid-cols-3">
        <.sponsor
          :for={sponsor <- @tier.companies}
          sponsor={sponsor}
          wide_logo={@theme.wide_logo}
        />
      </div>
    </section>
    """
  end

  attr :sponsor, :map, required: true
  attr :wide_logo, :boolean, default: false

  defp sponsor(assigns) do
    ~H"""
    <div class="flex flex-col gap-7">
      <div
        :if={@sponsor.logo}
        class={["flex items-center", if(@wide_logo, do: "h-25 w-full", else: "size-25")]}
      >
        <img
          src={Uploaders.Company.url({@sponsor.logo, @sponsor}, :original, signed: true)}
          alt={@sponsor.name}
          class="max-h-full max-w-full object-contain object-left"
        />
      </div>
      <div class="flex flex-col items-start gap-2.5">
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
          class="!m-0 h-11.25 !gap-1 !py-0 !pr-4.5 !pl-3.5"
          title_class="!text-base/normal !font-normal"
        />
      </div>
    </div>
    """
  end

  def partners(assigns) do
    assigns = assign(assigns, :partners, Config.event_partners())

    ~H"""
    <section id="partners" class="scroll-mt-10 overflow-hidden bg-blue-landing-darker pb-20">
      <div class="relative mx-auto h-50 w-full max-w-132.5 overflow-hidden">
        <img
          src="/images/sponsors/partners-glow.webp"
          alt=""
          class="pointer-events-none absolute top-42 left-1/2 h-310 w-300 max-w-none -translate-x-1/2 -translate-y-1/2 rotate-13 select-none"
        />
        <h2 class="relative pt-16 text-center font-pixel text-3xl text-white">
          <span class="block font-pixel-grid">{gettext("SEI is also backed")}</span>
          <span class="block">{gettext("by these partners:")}</span>
        </h2>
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

  defp partner_logo_size("eeum.svg"), do: "h-45 w-50"
  defp partner_logo_size("ipdj.svg"), do: "h-48 w-36"
  defp partner_logo_size("wumrm.svg"), do: "h-52 w-38"
  defp partner_logo_size(_), do: "h-45 w-auto"

  defp tier_kind(tier) do
    case String.downcase(tier.name) do
      "gold" <> _ -> :gold
      "bronze" <> _ -> :bronze
      _ -> :silver
    end
  end

  defp tab_class(:gold), do: "data-active:from-gold data-active:to-gold-shade"
  defp tab_class(:silver), do: "data-active:from-silver data-active:to-silver-shade"
  defp tab_class(:bronze), do: "data-active:from-bronze data-active:to-bronze-shade"

  defp theme(:gold) do
    %{
      bg: "bg-gold-dark",
      glow: "/images/sponsors/gold-glow.webp",
      glow_class: "-top-5 -left-85 h-80 w-208",
      wide_logo: true
    }
  end

  defp theme(:silver) do
    %{
      bg: "bg-silver-dark",
      glow: "/images/sponsors/silver-glow.webp",
      glow_class: "-top-65 -left-65 h-140 w-240",
      wide_logo: false
    }
  end

  defp theme(:bronze) do
    %{
      bg: "bg-bronze-dark",
      glow: "/images/sponsors/bronze-glow.webp",
      glow_class: "top-46 left-118 h-300 w-392 -translate-x-1/2 -translate-y-1/2 rotate-46",
      wide_logo: false
    }
  end
end
