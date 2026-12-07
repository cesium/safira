defmodule SafiraWeb.Landing.Components.ActivityCard do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Button

  attr :title, :string, doc: "The card title", required: true
  attr :description, :string, doc: "The card descrition", required: true
  attr :img_src, :string, doc: "The image url for the background", required: true
  attr :link, :string, doc: "The URL to where the user will be redirected", required: true
  attr :class, :string, default: ""
  attr :rest, :global

  def activity_card(assigns) do
    ~H"""
    <div
      class={[
        "@container/card group relative mx-auto aspect-square w-full overflow-hidden max-w-74 p-[clamp(0px,3cqmin,1rem)] hover:bg-blue",
        @class
      ]}
      {@rest}
    >
      <img src={@img_src} alt={@title} class="absolute inset-0 w-full h-full object-cover" />
      <div class="absolute inset-0 bg-linear-to-t from-black/60 to-black/20" />
      <div class="absolute inset-0 opacity-0 transition-all duration-600 ease-[cubic-bezier(1,0,0,1)] group-hover:opacity-35 group-hover:bg-linear-to-t from-blue-landing-dark to-blue-landing" />
      <div class="flex h-full flex-col justify-end gap-2 relative z-10 ">
        <p class="font-pixel leading-none text-[clamp(1.35rem,11cqw,2.5rem)]">{@title}</p>
        <p class="font-geist leading-snug text-[clamp(0.75rem,7cqw,0.9rem)]">{@description}</p>
        <div class="grid grid-rows-[1fr] transition-[grid-template-rows] duration-600 ease-[cubic-bezier(1,0,0,1)] lg:grid-rows-[0fr] lg:group-hover:grid-rows-[1fr] lg:group-focus-within:grid-rows-[1fr]">
          <div class="overflow-hidden">
            <div class="pt-2 opacity-100 transition-opacity duration-600 ease-[cubic-bezier(1,0,0,1)] lg:opacity-0 lg:group-hover:opacity-100 lg:group-focus-within:opacity-100">
              <.action_button
                title="Saber mais"
                icon="hero-arrow-right"
                class="m-0! w-fit"
                navigate={@link}
              />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end
end
