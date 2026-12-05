defmodule SafiraWeb.Landing.SpeakersLive.Components.Carousel do
  @moduledoc """
  Speakers carousel component.
  """
  use SafiraWeb, :component

  import SafiraWeb.Landing.Components.Speaker, only: [speaker_picture_url: 1]

  attr :entries, :list, required: true, doc: "list of `%{speaker: _, activity: _}`"
  attr :selected_index, :integer, required: true
  attr :entry_url, :any, required: true, doc: "function `(speaker, activity) -> url` to select it"

  def carousel(assigns) do
    assigns = assign(assigns, :selected, Enum.at(assigns.entries, assigns.selected_index).speaker)

    ~H"""
    <div id="speakers-carousel" phx-hook="SpeakersCarousel" class="relative isolate">
      <img
        id="speakers-carousel-glow"
        src={speaker_picture_url(@selected)}
        alt=""
        aria-hidden="true"
        class="pointer-events-none absolute top-0 left-0 -z-10 aspect-square w-28 scale-135 select-none object-cover blur-3xl md:w-42.5"
      />
      <ul
        id="speakers-carousel-list"
        class={[
          "flex items-end gap-2 overflow-x-auto md:gap-2.5",
          "-ml-26 pl-26 md:-ml-37.5 md:pl-37.5",
          "scrollbar-hide"
        ]}
      >
        <.picture
          :for={{%{speaker: speaker, activity: activity}, index} <- Enum.with_index(@entries)}
          speaker={speaker}
          selected={index == @selected_index}
          patch={@entry_url.(speaker, activity)}
        />
      </ul>
    </div>
    """
  end

  attr :speaker, :map, required: true
  attr :selected, :boolean, default: false
  attr :patch, :string, required: true

  defp picture(assigns) do
    ~H"""
    <li class={[
      "shrink-0",
      if(@selected, do: "w-28 md:w-42.5", else: "w-24 md:w-35")
    ]}>
      <.link
        patch={@patch}
        aria-current={@selected && "true"}
        class="block"
      >
        <img
          src={speaker_picture_url(@speaker)}
          alt={@speaker.name}
          class="aspect-square w-full select-none object-cover"
        />
      </.link>
    </li>
    """
  end
end
