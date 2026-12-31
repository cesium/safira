defmodule SafiraWeb.Landing.Components.SponsorTiers do
  @moduledoc """
  Sponsor tier and partner components shared by the sponsors and home pages.
  """
  use SafiraWeb, :component

  alias SafiraWeb.Config

  def tier_kind(tier) do
    case String.downcase(tier.name) do
      "gold" <> _ -> :gold
      "bronze" <> _ -> :bronze
      _ -> :silver
    end
  end

  attr :tier, :map, required: true
  attr :class, :string, default: ""
  attr :panel_class, :string, default: ""
  attr :rest, :global
  slot :inner_block, required: true

  def tier_section(assigns) do
    assigns = assign(assigns, :kind, tier_kind(assigns.tier))

    ~H"""
    <section class={["flex overflow-hidden", tier_background(@kind), @class]} {@rest}>
      <div class={["relative flex shrink-0 items-center", @panel_class]}>
        <img
          src={"/images/sponsors/#{@kind}-metaballs.webp"}
          alt=""
          class="pointer-events-none absolute inset-y-0 left-0 h-full max-w-none select-none"
        />
        <h2 class="relative font-pixel uppercase text-white">
          <span class="block">{@tier.name}</span>
          <span class="block font-pixel-grid">{gettext("Sponsors")}</span>
        </h2>
      </div>
      {render_slot(@inner_block)}
    </section>
    """
  end

  attr :class, :string, default: ""
  attr :panel_class, :string, default: ""
  attr :row_class, :string, default: ""
  attr :logo_class, :string, required: true
  attr :rest, :global

  def partners_section(assigns) do
    assigns = assign(assigns, :partners, Config.event_partners())

    ~H"""
    <section class={["overflow-hidden bg-blue-landing-darker", @class]} {@rest}>
      <div class={["relative mx-auto flex items-center justify-center", @panel_class]}>
        <img
          src="/images/sponsors/partners-metaballs.webp"
          alt=""
          class="pointer-events-none absolute inset-0 size-full object-cover select-none"
        />
        <h2 class="relative text-center font-pixel text-white">
          <span class="block font-pixel-grid">{gettext("SEI is also backed")}</span>
          <span class="block">{gettext("by these partners:")}</span>
        </h2>
      </div>
      <div class={["flex flex-wrap items-center", @row_class]}>
        <.link
          :for={partner <- @partners}
          href={partner.url}
          target="_blank"
          rel="noreferrer"
          class="opacity-90 transition-opacity hover:opacity-100"
        >
          <img src={"/images/partners/#{partner.logo}"} alt={partner.name} class={@logo_class} />
        </.link>
      </div>
    </section>
    """
  end

  defp tier_background(:gold), do: "bg-gold-dark"
  defp tier_background(:silver), do: "bg-silver-dark"
  defp tier_background(:bronze), do: "bg-bronze-dark"
end
