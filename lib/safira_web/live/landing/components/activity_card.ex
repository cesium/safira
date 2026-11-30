defmodule SafiraWeb.Landing.Components.ActivityCard do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Button

  attr :title, :string, doc: "The card title", required: true
  attr :description, :string, doc: "The card descrition", required: true
  attr :link, :string, doc: "The URL to where the user will be redirected", required: true

  def activity_card(assigns) do
    ~H"""
    <div class="@container/card group w-full aspect-square max-w-74 mx-auto relative hover:bg-blue p-[clamp(0px,3cqmin,1rem)] overflow-hidden">
      <img src={@link} class="absolute inset-0 w-full h-full object-cover" />
      <div class="absolute inset-0 bg-linear-to-t from-black/60 to-black/20"/>
      <div class="absolute inset-0 opacity-0 transition-all duration-600 ease-[cubic-bezier(1,0,0,1)] group-hover:opacity-80 group-hover:bg-blue-landing-dark/70" />
      <div class="flex h-full flex-col justify-end gap-2 relative z-10 ">
        <p class="font-pixel leading-none text-[clamp(1.35rem,11cqw,2.5rem)]">{@title}</p>
        <p class="font-geist leading-snug text-[clamp(0.75rem,7cqw,0.9rem)]">{@description}</p>
        <div class="grid grid-rows-[0fr] transition-[grid-template-rows] duration-600 ease-[cubic-bezier(1,0,0,1)] group-hover:grid-rows-[1fr]">
          <div class="overflow-hidden">
            <div class="pt-2 opacity-0 transition-opacity duration-600 ease-[cubic-bezier(1,0,0,1)] group-hover:opacity-100">
              <.action_button
                title="Saber mais"
                icon="hero-arrow-right"
              />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end
end
