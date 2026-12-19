defmodule SafiraWeb.Landing.SpeakersLive.Components.Carousel do
  @moduledoc """
  Speakers carousel component.
  """
  use SafiraWeb, :component

  import SafiraWeb.Landing.Components.Speaker, only: [speaker_picture_url: 1]

  attr :date, Date, required: true
  attr :entries, :list, required: true, doc: "list of `%{speaker: _, activity: _}`"
  attr :selected_index, :integer, required: true

  def carousel(assigns) do
    ~H"""
    <div id={"speakers-carousel-#{@date}"} phx-hook="SpeakersCarousel" class="relative isolate">
      <img
        src={speaker_picture_url(Enum.at(@entries, @selected_index).speaker)}
        alt=""
        aria-hidden="true"
        class="pointer-events-none absolute top-0 left-0 -z-10 aspect-square w-28 scale-135 select-none object-cover blur-3xl md:w-42.5"
      />
      <ul class={[
        "flex gap-2 overflow-x-auto pt-5 md:gap-2.5 md:pt-7",
        "-ml-26 pl-26 md:-ml-37.5 md:pl-37.5",
        "pr-[calc(100%-(--spacing(24)))] md:pr-[calc(100%-(--spacing(35)))]",
        "snap-x snap-mandatory scroll-pl-26 md:scroll-pl-37.5",
        "scrollbar-hide"
      ]}>
        <li
          :for={{%{speaker: speaker, activity: activity}, index} <- Enum.with_index(@entries)}
          class="w-24 shrink-0 snap-start snap-always md:w-35"
        >
          <.link
            patch={
              ~p"/speakers?#{[date: Date.to_iso8601(@date), speaker_id: speaker.id, activity_id: activity.id]}"
            }
            replace
            aria-current={index == @selected_index && "true"}
            class={[
              "block origin-bottom-left transition-transform duration-300",
              index == @selected_index && "scale-120",
              index > @selected_index && "translate-x-5 md:translate-x-7"
            ]}
          >
            <img
              src={speaker_picture_url(speaker)}
              alt={speaker.name}
              class="aspect-square w-full select-none object-cover"
            />
          </.link>
        </li>
      </ul>
    </div>
    """
  end
end
