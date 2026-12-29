defmodule SafiraWeb.Landing.HomeLive.Components.About do
  @moduledoc """
  About section component showcasing event activities in a bento grid layout.
  """
  use SafiraWeb, :component

  def about(assigns) do
    assigns = assign(assigns, :activities, activities())

    ~H"""
    <div class="flex flex-col items-center py-12 text-white">
      <div class="max-w-3xl text-center space-y-6 mb-16">
        <h2 class="font-pixel lg:text-3xl text-4xl md:text-5xl leading-tight">
          The Software Engineering Week is back, <br /> let's just
          <span class="underline underline-offset-8">SEI</span>
          that
        </h2>

        <div class="font-geist space-y-4 text-base leading-relaxed max-w-2xl mx-auto">
          <p>
            After a year’s break, we’re back and better than ever! SEI is returning with an incredible lineup of speakers, sponsors, and challenges.
          </p>
          <p>
            Get ready for four days packed with learning, opportunities, and, most excitingly, amazing prizes. Explore everything we have planned for you right here!
          </p>
        </div>
      </div>

      <div
        id="activity-carousel"
        class="self-stretch -mx-7.5 md:-mx-15.5 lg:mx-0"
        phx-hook="ActivityCarousel"
        phx-update="ignore"
      >
        <div
          data-carousel-track
          class="relative flex gap-3 px-8 overflow-x-auto overscroll-x-contain snap-x snap-mandatory scrollbar-hide md:px-[27.5%] lg:mx-auto lg:grid lg:max-w-305 lg:grid-cols-4 lg:overflow-visible lg:px-0"
        >
          <.activity_card
            :for={activity <- @activities}
            class={activity.class}
            title={activity.title}
            description={activity.description}
            img_src={activity.img_src}
          />
        </div>

        <div
          class="mt-10 flex justify-center lg:hidden"
          role="group"
          aria-label="Selecionar atividade"
        >
          <button
            :for={{activity, index} <- Enum.with_index(@activities)}
            type="button"
            data-carousel-dot
            aria-label={"Mostrar #{activity.title}"}
            aria-current={to_string(index == 0)}
            class="group flex h-11 shrink-0 items-center justify-center px-2 focus-visible:outline focus-visible:outline-accent"
          >
            <span
              aria-hidden="true"
              class="block size-2 overflow-hidden bg-white/40 group-aria-[current=true]:w-10"
            >
              <span
                data-carousel-progress
                class="block h-full w-full origin-left bg-accent scale-x-0 motion-reduce:group-aria-[current=true]:scale-x-100"
              />
            </span>
          </button>
        </div>
      </div>
    </div>
    """
  end

  defp activities do
    [
      %{
        title: "Stands",
        description:
          "Explore company stands throughout the event venue and discover the opportunities they have in store for you.",
        img_src: ~p"/images/landing/stands.webp",
        class: "lg:col-start-1 lg:row-start-1"
      },
      %{
        title: "Gameshows",
        description:
          "Watch or take part in live competitions, and you might even walk away with a prize!",
        img_src: ~p"/images/landing/gameshows.webp",
        class: "lg:col-start-1 lg:row-start-3"
      },
      %{
        title: "Workshops",
        description: "Engage with interactive activities led by speakers and companies.",
        img_src: ~p"/images/landing/workshops.webp",
        class: "lg:col-start-2 lg:row-start-2"
      },
      %{
        title: "Talks",
        description:
          "Deepen your knowledge in tech topics with special guest speakers from renowned companies.",
        img_src: ~p"/images/landing/talks.webp",
        class: "lg:col-start-3 lg:row-start-1"
      },
      %{
        title: "Panel Discussions",
        description:
          "Join a panel of guests as they share perspectives, exchange ideas, and explore exciting topics together. ",
        img_src: ~p"/images/landing/panel_discussions.webp",
        class: "lg:col-start-3 lg:row-start-3"
      },
      %{
        title: "Leisure",
        description:
          "Connect with everyone at the event, from fellow students to industry professionals.",
        img_src: ~p"/images/landing/leisure.webp",
        class: "lg:col-start-4 lg:row-start-2"
      },
      %{
        title: "Nightlife",
        description: "Unwind and have fun at some of the city’s most iconic venues.",
        img_src: ~p"/images/landing/nightlife.webp",
        class: "lg:col-start-4 lg:row-start-4"
      }
    ]
  end

  attr :title, :string, doc: "The card title", required: true
  attr :description, :string, doc: "The card descrition", required: true
  attr :img_src, :string, doc: "The image url for the background", required: true
  attr :class, :string, default: ""

  defp activity_card(assigns) do
    ~H"""
    <div class={[
      "relative aspect-square w-full shrink-0 overflow-hidden p-3 snap-center md:p-4 lg:row-span-2 lg:snap-align-none",
      @class
    ]}>
      <img
        src={@img_src}
        alt={@title}
        loading="lazy"
        class="absolute inset-0 w-full h-full object-cover"
      />
      <div class="absolute inset-0 bg-linear-to-t from-black/60 to-black/20" />
      <div class="flex h-full flex-col justify-end gap-2 relative z-10 ">
        <p class="font-pixel leading-none text-2xl xl:text-3xl">{@title}</p>
        <p class="font-geist leading-snug text-sm lg:text-xs xl:text-sm">{@description}</p>
      </div>
    </div>
    """
  end
end
