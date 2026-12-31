defmodule SafiraWeb.Landing.HomeLive.Components.Sponsors do
  @moduledoc """
  Sponsors and partners section.
  """
  use SafiraWeb, :component

  import SafiraWeb.Components.Button
  import SafiraWeb.Landing.Components.SponsorTiers

  alias Safira.Uploaders

  attr :tiers, :list, required: true

  def sponsors(assigns) do
    ~H"""
    <section class="px-5 text-white md:px-12.5">
      <header class="text-center">
        <h2 class="font-pixel text-2xl leading-snug md:text-4xl">
          <span class="font-pixel-grid opacity-70">{gettext("And then, of course,")}</span>
          <br />{gettext("the sponsors")}
        </h2>
        <p class="mx-auto mt-3 max-w-150 font-geist text-base font-light leading-normal">
          {gettext(
            "The companies we've partnered with are the other part of what puts this week together. You'll have the opportunity to connect with them, expand your network and, who knows, score your next internship or job."
          )}
        </p>
      </header>

      <div class="mt-7.5 flex flex-col gap-2.5 lg:mt-15 lg:gap-3.75">
        <.tier_section
          :for={tier <- @tiers}
          tier={tier}
          panel_class="h-40 w-38.5 pl-5 text-xl lg:h-50 lg:w-57 lg:pl-6 lg:text-2xl"
        >
          <div class={[
            "grid flex-1 grid-cols-1 content-center justify-items-center gap-x-5 py-8.25 pr-4 sm:grid-cols-3 lg:gap-x-10 lg:py-15 lg:pr-9.5",
            grid_class(tier_kind(tier))
          ]}>
            <.sponsor_logo
              :for={sponsor <- Enum.shuffle(tier.companies)}
              sponsor={sponsor}
              class={logo_class(tier_kind(tier))}
            />
          </div>
        </.tier_section>

        <.partners_section
          class="lg:flex"
          panel_class="h-32 max-w-90 text-xl lg:h-40 lg:w-105 lg:max-w-none lg:text-2xl"
          row_class="flex-1 justify-between gap-x-2 gap-y-5 px-7.5 pt-4 pb-8.25 sm:justify-center sm:gap-x-15 lg:py-5.5"
          logo_class="h-19 lg:h-29"
        />
      </div>

      <.action_button
        navigate={~p"/sponsors"}
        title={gettext("Go to Sponsors")}
        icon="hero-arrow-right"
        icon_pos="right"
        class="mt-7.5 w-fit"
      />
    </section>
    """
  end

  attr :sponsor, :map, required: true
  attr :class, :string, required: true

  defp sponsor_logo(assigns) do
    ~H"""
    <a
      href={@sponsor.url}
      target="_blank"
      rel="noreferrer"
      class={[
        "flex w-full items-center justify-center opacity-90 transition-opacity hover:opacity-100",
        @class
      ]}
    >
      <img
        :if={@sponsor.logo}
        src={Uploaders.Company.url({@sponsor.logo, @sponsor}, :original)}
        alt={@sponsor.name}
        loading="lazy"
        class="size-full object-contain"
      />
      <span :if={!@sponsor.logo} class="text-center font-pixel text-base lg:text-xl">
        {@sponsor.name}
      </span>
    </a>
    """
  end

  defp grid_class(:gold), do: "gap-y-4 lg:gap-y-8"
  defp grid_class(:silver), do: "gap-y-6 lg:gap-y-14 xl:grid-cols-4"
  defp grid_class(:bronze), do: "gap-y-6 lg:gap-y-10 xl:grid-cols-5"

  defp logo_class(:gold), do: "h-12 max-w-39 lg:h-20 lg:max-w-59"
  defp logo_class(:silver), do: "h-9 max-w-29.5 lg:h-14 lg:max-w-48"
  defp logo_class(:bronze), do: "h-9 max-w-29.5 lg:h-12 lg:max-w-38"
end
