defmodule SafiraWeb.Landing.HomeLive.Components.Speakers do
  @moduledoc """
  Highlighted speakers section.
  """
  use SafiraWeb, :component

  import SafiraWeb.Components.Button

  @min_slides 22

  attr :speakers, :list, required: true

  def speakers(assigns) do
    assigns = assign(assigns, :slides, slides(assigns.speakers))

    ~H"""
    <section class="text-white">
      <div class="px-6.5 md:px-15">
        <h2 class="font-pixel text-2xl leading-snug md:text-4xl">
          <span class="font-pixel-grid opacity-70">{gettext("Meet our star-studded")}</span>
          <br />{gettext("cast of speakers")}
        </h2>
        <p class="mt-3 max-w-150 font-geist text-base font-light leading-normal">
          {gettext(
            "Our speakers are part of what truly puts this week together. We invite you to browse through them and discover who they are, where they work, and the impact they bring. You can also see their LinkedIn profiles."
          )}
        </p>
      </div>

      <div
        id="highlighted-speakers"
        class="mt-11.75 overflow-x-clip"
        phx-hook="HighlightedSpeakers"
        phx-update="ignore"
      >
        <ul
          aria-hidden="true"
          class="relative mx-auto h-48 w-16 md:h-63 md:w-21 2xl:h-96 2xl:w-32"
        >
          <li
            :for={speaker <- @slides}
            data-slide
            class="absolute inset-y-0 -translate-x-1/2 opacity-0"
          >
            <img
              src={speaker_picture_url(speaker)}
              alt=""
              loading="lazy"
              class="size-full select-none object-cover"
            />
          </li>
        </ul>

        <div class="relative mx-6.5 -mt-16 flex items-center justify-between gap-2 bg-dark-shade/60 px-3 py-5 backdrop-blur-sm sm:mx-auto sm:w-fit sm:max-w-xl sm:gap-15 sm:px-5">
          <.arrow icon="hero-arrow-left" label={gettext("Previous speaker")} data-previous />
          <div data-panels aria-live="polite" class="grid min-w-0 flex-1 items-center text-center">
            <div
              :for={{speaker, index} <- Enum.with_index(@speakers)}
              data-current={index == 0}
              class="col-start-1 row-start-1 min-w-0 wrap-break-word not-data-current:invisible"
            >
              <h3 class="font-pixel text-xl leading-none md:text-3xl">{speaker.name}</h3>
              <p class="mt-2.5 font-pixel-grid text-base leading-snug text-white/70 md:text-lg">
                {speaker.title}
              </p>
              <p class="mt-2 font-pixel-grid text-base leading-none text-white/70 md:text-lg">
                <span class="text-white/50">@</span> {speaker.company}
              </p>
            </div>
          </div>
          <.arrow icon="hero-arrow-right" label={gettext("Next speaker")} data-next />
        </div>

        <div data-panels class="mt-6 grid justify-items-center px-6.5">
          <div
            :for={{speaker, index} <- Enum.with_index(@speakers)}
            data-current={index == 0}
            class="col-start-1 row-start-1 not-data-current:invisible"
          >
            <.action_button
              navigate={speaker_link(speaker)}
              title={gettext("More about %{name}", name: first_name(speaker))}
              icon="hero-arrow-right"
              icon_pos="right"
            />
          </div>
        </div>
      </div>
    </section>
    """
  end

  attr :icon, :string, required: true
  attr :label, :string, required: true
  attr :rest, :global

  defp arrow(assigns) do
    ~H"""
    <.action_button
      type="button"
      variant="softer"
      icon={@icon}
      aria-label={@label}
      class="m-0! shrink-0 gap-0! p-2!"
      {@rest}
    />
    """
  end

  defp slides(speakers) do
    copies = ceil(@min_slides / length(speakers))

    speakers |> List.duplicate(copies) |> List.flatten()
  end

  defp first_name(speaker), do: speaker.name |> String.split() |> hd()

  defp speaker_link(%{activities: []}), do: ~p"/speakers"

  defp speaker_link(%{activities: [activity | _]} = speaker) do
    ~p"/speakers?date=#{Date.to_iso8601(activity.date)}&speaker_id=#{speaker.id}"
  end
end
