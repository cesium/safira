defmodule SafiraWeb.Landing.Components.SponsorTiers do
  @moduledoc """
  Sponsor tier components shared by the sponsors and home pages.
  """
  use SafiraWeb, :component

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
    assigns = assign(assigns, :theme, theme(tier_kind(assigns.tier)))

    ~H"""
    <section class={["flex overflow-hidden", @theme.bg, @class]} {@rest}>
      <div class={["relative flex shrink-0 items-center", @panel_class]}>
        <img
          src={@theme.metaballs}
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

  def partners_heading(assigns) do
    ~H"""
    <h2 class={["font-pixel text-white", @class]}>
      <span class="block font-pixel-grid">{gettext("SEI is also backed")}</span>
      <span class="block">{gettext("by these partners:")}</span>
    </h2>
    """
  end

  defp theme(:gold), do: %{bg: "bg-gold-dark", metaballs: "/images/sponsors/gold-metaballs.webp"}

  defp theme(:silver),
    do: %{bg: "bg-silver-dark", metaballs: "/images/sponsors/silver-metaballs.webp"}

  defp theme(:bronze),
    do: %{bg: "bg-bronze-dark", metaballs: "/images/sponsors/bronze-metaballs.webp"}
end
