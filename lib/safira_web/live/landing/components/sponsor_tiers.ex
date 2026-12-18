defmodule SafiraWeb.Landing.Components.SponsorTiers do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Button

  alias Safira.Uploaders

  attr :tier, :map, required: true

  def tier_section(assigns) do
    assigns = assign(assigns, :theme, theme(tier_kind(assigns.tier)))

    ~H"""
    <section
      id={tier_id(@tier)}
      class={["scroll-mt-10 flex flex-col overflow-hidden lg:flex-row", @theme.bg]}
    >
      <div class="relative flex h-40 w-full shrink-0 items-center px-6 md:px-7.5 lg:h-62.5 lg:w-66">
        <img
          src={@theme.glow}
          alt=""
          class="pointer-events-none absolute inset-0 size-full object-cover select-none max-lg:mask-b-from-50%"
        />
        <h2 class="relative font-pixel text-3xl uppercase text-white">
          <span class="block">{@tier.name}</span>
          <span class="block font-pixel-grid">{gettext("Sponsors")}</span>
        </h2>
      </div>
      <div class="grid flex-1 grid-cols-1 gap-x-5 gap-y-7.5 px-6 pb-7.5 md:grid-cols-2 md:px-7.5 lg:py-7.5 lg:pl-0 lg:pr-5 xl:grid-cols-3">
        <.sponsor_card :for={sponsor <- @tier.companies} sponsor={sponsor} tier={@tier} />
      </div>
    </section>
    """
  end

  attr :sponsor, :map, required: true
  attr :tier, :map, required: true

  def sponsor_card(assigns) do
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

  attr :class, :string, default: ""

  def partners_heading(assigns) do
    ~H"""
    <h2 class={["font-pixel text-white", @class]}>
      <span class="block font-pixel-grid">{gettext("SEI is also backed")}</span>
      <span class="block">{gettext("by these partners:")}</span>
    </h2>
    """
  end

  def tier_id(tier), do: tier.name |> String.downcase() |> String.replace(~r/\W+/, "-")

  def tier_kind(tier) do
    case String.downcase(tier.name) do
      "gold" <> _ -> :gold
      "bronze" <> _ -> :bronze
      _ -> :silver
    end
  end

  defp host(url) do
    case URI.parse(url) do
      %URI{host: host} when is_binary(host) -> String.replace_prefix(host, "www.", "")
      _ -> url
    end
  end

  defp logo_class(:gold), do: "h-25 w-50"
  defp logo_class(_), do: "size-25"

  defp theme(:gold) do
    %{
      bg: "bg-gold-dark",
      glow: "/images/sponsors/gold-glow.webp"
    }
  end

  defp theme(:silver) do
    %{
      bg: "bg-silver-dark",
      glow: "/images/sponsors/silver-glow.webp"
    }
  end

  defp theme(:bronze) do
    %{
      bg: "bg-bronze-dark",
      glow: "/images/sponsors/bronze-glow.webp"
    }
  end
end
