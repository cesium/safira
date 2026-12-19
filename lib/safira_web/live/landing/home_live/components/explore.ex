defmodule SafiraWeb.Landing.HomeLive.Components.Explore do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Button, only: [action_button: 1]

  attr :active_feature_flags, :list, required: true

  def explore(assigns) do
    show_team? = "team_enabled" in assigns.active_feature_flags
    show_faqs? = "faqs_enabled" in assigns.active_feature_flags

    assigns =
      assign(assigns,
        show_prizes?: "challenges_enabled" in assigns.active_feature_flags,
        show_team?: show_team?,
        show_faqs?: show_faqs?,
        show_more?: show_team? or show_faqs?
      )

    ~H"""
    <section
      :if={@show_prizes? or @show_more?}
      class={[
        "mb-5 grid items-start gap-12 lg:gap-8",
        @show_prizes? && @show_more? && "lg:grid-cols-2"
      ]}
    >
      <.prizes :if={@show_prizes?} />
      <.explore_more :if={@show_more?} show_team?={@show_team?} show_faqs?={@show_faqs?} />
    </section>
    """
  end

  defp prizes(assigns) do
    ~H"""
    <div class="flex flex-col gap-5">
      <div>
        <span class="font-pixel-grid text-2xl leading-tight font-normal text-white sm:text-3xl lg:text-4xl lg:leading-10">
          To top it all off, we have<br />
        </span>
        <span class="font-pixel text-2xl leading-tight font-normal text-white sm:text-3xl lg:text-4xl lg:leading-10">
          incredible prizes
        </span>
      </div>
      <p class="font-geist text-base leading-6 font-light text-white">
        By participating in challenges, you can win yourself some amazing prizes, from a new Apple Watch Series 12 to an incredible pair of Beoplay EX earbuds from Bang & Olufsen. Curious?
      </p>

      <figure class="relative">
        <div aria-hidden="true" class="absolute inset-x-0 top-[12%] bottom-0 bg-[#1A1A1A]"></div>

        <img
          src={~p"/images/landing/prizes.webp"}
          alt={gettext("HomePod mini, Apple Watch and Beoplay EX earbuds")}
          width="1320"
          height="699"
          loading="lazy"
          class="relative mx-auto block h-auto max-w-full size-110"
        />
      </figure>
      <.action_button
        navigate={~p"/challenges"}
        title={gettext("Go to Challenges")}
        icon="hero-arrow-right"
        icon_pos="right"
        class="m-0! w-fit px-3! py-2!  text-sm! font-normal!"
      />
    </div>
    """
  end

  attr :show_team?, :boolean, required: true
  attr :show_faqs?, :boolean, required: true

  defp explore_more(assigns) do
    ~H"""
    <div class="flex flex-col">
      <div class="lg:pb-8 pb-4">
        <span class="font-pixel-grid text-2xl leading-tight font-normal text-white sm:text-3xl lg:text-4xl lg:leading-10">
          Explore more
        </span>
      </div>
      <div
        :if={@show_team?}
        class="mt-2 flex flex-col items-start gap-3 border-t-2 border-white/20 pt-4"
      >
        <p class="font-geist text-base leading-6 font-light text-white">
          SEI is organized by CeSIUM. Meet the team in the backstage that’s making this week happen.
        </p>
        <.action_button
          navigate={~p"/team"}
          title={gettext("Go to Team")}
          icon="hero-arrow-right"
          icon_pos="right"
          class="m-0! w-fit px-3! py-2!  text-sm! font-normal!"
        />
      </div>
      <div
        :if={@show_faqs?}
        class={[
          "flex flex-col items-start gap-3 border-t-2 border-white/20 pt-4",
          if(@show_team?, do: "mt-8", else: "mt-2")
        ]}
      >
        <p class="font-geist text-base leading-6 font-light text-white">
          Get all the important info you need to attend in one place. Check out our Info & Help Page.
        </p>
        <.action_button
          navigate={~p"/faqs"}
          title={gettext("Go to Info & Help")}
          icon="hero-arrow-right"
          icon_pos="right"
          class="m-0! w-fit  px-3! py-2!  text-sm! font-normal!"
        />
      </div>
    </div>
    """
  end
end
