defmodule SafiraWeb.Landing.HomeLive.Components.Schedule do
  use SafiraWeb, :component

  def schedule(assigns) do
    ~H"""
    <div class="flex flex-col gap-5">
      <div class="w-full text-right text-light">
        <div class="mb-4">
          <span class="text-4xl font-normal font-pixel-grid leading-10">
            We’ve prepared a<br />
          </span>
          <span class="text-4xl font-normal font-pixel leading-10">jam-packed schedule for you</span>
        </div>
        <div class="text-base font-light font-geist leading-6">
          There’s plenty of the activities you’ve seen above to go around for four days, and<br />we promise you won’t find more dull moments than you’d wish for.
        </div>
      </div>
      <div
        class="flex w-full min-w-0 flex-col gap-5 focus-visible:outline focus-visible:outline-accent lg:flex-row lg:overflow-x-auto"
        role="region"
        aria-label={gettext("Schedule preview")}
        tabindex="0"
      >
        <.schedule_card
          status="past"
          label="1m ago"
          category="Evento"
          title="Evento fictício porque pus os primeiros eventos em baixo lol"
          detail="Already over"
        />
        <.schedule_card
          status="current"
          label="NOW"
          category="Workshop"
          title="Desafio Nesting Automático"
          detail="Currently happening at CP2 – 0.07"
        />
        <.schedule_card
          status="current"
          label="NOW"
          category="Workshop"
          title="From Alerts to Action: Automating the Life of a Security Analyst with SecOps"
          detail="Currently happening at CP2 – 0.07"
        />
        <.schedule_card
          status="upcoming"
          label="in 1h"
          category="Talk"
          title="How Are You Closing the Gaps? The Good, the bad and the Ugly About Vulnerability Management"
          detail="Starts at 11:30 at CP2 – B1"
        />
        <.schedule_card
          status="upcoming"
          label="in 2h"
          category="Pitch"
          title="Uphold"
          detail="Starts at 12:30 at CP2 – B1"
        />
      </div>
    </div>
    """
  end

  attr :status, :string, required: true
  attr :label, :string, required: true
  attr :category, :string, required: true
  attr :title, :string, required: true
  attr :detail, :string, required: true

  defp schedule_card(assigns) do
    ~H"""
    <div class="self-stretch inline-flex justify-start items-center gap-5 md:flex-col md:items-start">
      <div class="w-24 h-10 bg-accent inline-flex flex-col justify-center items-center gap-2.5">
        <div class="justify-start text-light text-base font-normal font-pixel leading-6">
          {@label}
        </div>
      </div>

      <div class="flex-1 inline-flex flex-col justify-center items-start gap-1.5">
        <div class="self-stretch justify-start">
          <span class="text-light text-lg font-normal font-pixel-grid leading-6">
            {@category}<br />
          </span>
          <span class="text-light text-lg font-normal font-pixel leading-6">{@title}</span>
        </div>

        <div class="self-stretch justify-start text-light text-base font-normal font-pixel-grid leading-5">
          {@detail}
        </div>
      </div>
    </div>
    """
  end
end
