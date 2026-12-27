defmodule SafiraWeb.Landing.SpeakersLive.Components.Carousel do
  @moduledoc """
  Speakers carousel component.
  """
  use SafiraWeb, :component

  import SafiraWeb.Landing.Components.Speaker, only: [speaker_picture_url: 1]

  attr :date, Date, required: true
  attr :speakers, :list, required: true
  attr :selected_index, :integer, required: true

  def carousel(assigns) do
    ~H"""
    <div class="relative isolate">
      <img
        src={speaker_picture_url(Enum.at(@speakers, @selected_index))}
        alt=""
        class="pointer-events-none absolute -top-8 -left-8 -z-10 size-45 object-cover blur-3xl md:-top-7.5 md:-left-7.5 md:size-57.5"
      />
      <ul
        id={"speakers-carousel-#{@date}"}
        phx-hook="SpeakersCarousel"
        class="flex gap-2 overflow-x-auto pt-5 md:gap-2.5 md:pt-7.5 -ml-6.5 pl-6.5 md:-ml-37.5 md:pl-37.5 after:w-full after:shrink-0 snap-x snap-mandatory scroll-pl-6.5 md:scroll-pl-37.5 mask-l-from-95% mask-r-from-90% scrollbar-hide animate-fade-in"
      >
        <li
          :for={{speaker, index} <- Enum.with_index(@speakers)}
          class="w-24 shrink-0 snap-start snap-always md:w-35"
        >
          <.link
            patch={~p"/speakers?date=#{Date.to_iso8601(@date)}&speaker_id=#{speaker.id}"}
            replace
            aria-current={index == @selected_index && "true"}
            class={[
              "block origin-bottom-left transition-transform duration-300",
              index == @selected_index && "scale-120 md:scale-121",
              index > @selected_index && "translate-x-5 md:translate-x-7.5"
            ]}
          >
            <img
              src={speaker_picture_url(speaker)}
              alt={speaker.name}
              loading="lazy"
              class="aspect-square w-full select-none object-cover"
            />
          </.link>
        </li>
      </ul>
    </div>
    """
  end
end
