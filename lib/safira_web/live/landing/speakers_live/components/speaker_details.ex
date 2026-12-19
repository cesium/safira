defmodule SafiraWeb.Landing.SpeakersLive.Components.SpeakerDetails do
  @moduledoc """
  Speaker details component.
  """
  use SafiraWeb, :component

  import SafiraWeb.Components.Button

  attr :speaker, :map, required: true
  attr :activity, :map, required: true
  attr :schedule_enabled?, :boolean, default: false
  attr :class, :any, default: nil

  def speaker_details(assigns) do
    assigns = assign(assigns, :id, "speaker-details-#{assigns.speaker.id}-#{assigns.activity.id}")

    ~H"""
    <div id={@id} class={["group flex flex-col gap-6 text-white lg:gap-5", @class]}>
      <.row>
        <:speaker><.speaker_info speaker={@speaker} /></:speaker>
        <:activity><.activity_info activity={@activity} /></:activity>
        <:action :if={@schedule_enabled?}>
          <.action_button
            navigate={~p"/schedule?#{[date: Date.to_iso8601(@activity.date)]}" <> "##{@activity.id}"}
            variant="softer"
            title={gettext("Go to Schedule")}
            icon="hero-arrow-right"
            icon_pos="right"
            class="m-0! py-2!"
            title_class="text-base font-normal"
          />
        </:action>
      </.row>

      <.row>
        <:speaker><.socials :if={@speaker.socials} socials={@speaker.socials} /></:speaker>
        <:activity :if={@speaker.biography}>
          <.biography text={@speaker.biography} />
        </:activity>
        <:action :if={@speaker.biography}>
          <.read_more_button target={@id} />
        </:action>
      </.row>
    </div>
    """
  end

  slot :speaker
  slot :activity
  slot :action

  defp row(assigns) do
    ~H"""
    <div class="flex flex-col gap-4 lg:flex-row lg:gap-5">
      <div class="min-w-0 lg:flex-1">{render_slot(@speaker)}</div>
      <div class={[
        "min-w-0 lg:min-h-20 lg:w-104",
        @activity != [] && "border-l-2 border-white/20 pl-5"
      ]}>
        {render_slot(@activity)}
      </div>
      <div class="flex lg:w-52 lg:items-center lg:justify-end">{render_slot(@action)}</div>
    </div>
    """
  end

  attr :speaker, :map, required: true

  defp speaker_info(assigns) do
    ~H"""
    <h2 class="font-pixel text-3xl leading-snug">{@speaker.name}</h2>
    <p class="mt-2.5 font-pixel-grid text-lg leading-snug">{@speaker.title}</p>
    <p class="font-pixel-grid text-lg leading-snug">{@speaker.company}</p>
    """
  end

  attr :activity, :map, required: true

  defp activity_info(assigns) do
    ~H"""
    <p class="flex gap-3 font-geist text-sm font-light leading-snug">
      <span>{display_time(@activity.time_start)}-{display_time(@activity.time_end)}</span>
      <span :if={@activity.location}>{@activity.location}</span>
    </p>
    <p :if={@activity.category} class="font-pixel-grid text-lg leading-snug">
      {@activity.category.name}
    </p>
    <p class="truncate font-pixel text-lg leading-snug" title={@activity.title}>
      {@activity.title}
    </p>
    """
  end

  attr :socials, :map, required: true

  defp socials(assigns) do
    ~H"""
    <div class="flex flex-wrap gap-1.5">
      <.social
        :if={@socials.linkedin}
        icon="fa-brand-linkedin"
        title="LinkedIn"
        href={"https://linkedin.com/in/#{@socials.linkedin}"}
      />
      <.social
        :if={@socials.github}
        icon="fa-brand-github"
        title="GitHub"
        href={"https://github.com/#{@socials.github}"}
      />
      <.social
        :if={@socials.x}
        icon="fa-brand-x-twitter"
        title={gettext("X (formerly Twitter)")}
        href={"https://x.com/#{@socials.x}"}
      />
      <.social
        :if={@socials.website}
        icon="fa-globe-solid"
        title={gettext("Website")}
        href={@socials.website}
      />
    </div>
    """
  end

  attr :icon, :string, required: true
  attr :title, :string, required: true
  attr :href, :string, required: true

  defp social(assigns) do
    ~H"""
    <.action_button
      href={@href}
      target="_blank"
      rel="noopener noreferrer"
      variant="standard"
      title={@title}
      icon={@icon}
      icon_pos="top"
      class="m-0! gap-1! px-3! py-1.5!"
      title_class="text-base font-normal"
    />
    """
  end

  attr :text, :string, required: true

  defp biography(assigns) do
    ~H"""
    <div class="relative h-20 overflow-hidden group-data-expanded:h-auto">
      <p class="whitespace-pre-line font-geist text-base leading-snug">{@text}</p>
      <div class="pointer-events-none absolute inset-0 bg-linear-to-b from-black/60 to-black group-data-expanded:hidden" />
    </div>
    """
  end

  attr :target, :string, required: true, doc: "id of the `speaker_details/1` to expand"

  defp read_more_button(assigns) do
    assigns =
      assign(assigns,
        toggle: JS.toggle_attribute({"data-expanded", "true"}, to: "##{assigns.target}")
      )

    ~H"""
    <.action_button
      variant="softer"
      title={gettext("Read about")}
      icon="hero-information-circle"
      class="m-0! py-2! group-data-expanded:hidden"
      title_class="text-base font-normal"
      phx-click={@toggle}
    />
    <.action_button
      variant="softer"
      title={gettext("Show less")}
      icon="hero-information-circle"
      class="m-0! py-2! not-group-data-expanded:hidden"
      title_class="text-base font-normal"
      phx-click={@toggle}
    />
    """
  end
end
