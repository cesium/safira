defmodule SafiraWeb.Landing.SpeakersLive.Components.SpeakerDetails do
  @moduledoc """
  Speaker details component.
  """
  use SafiraWeb, :component

  import SafiraWeb.Components.Button

  attr :speaker, :map, required: true
  attr :activity, :map, required: true
  attr :schedule_url, :string, default: nil, doc: "link to the activity in the schedule"
  attr :class, :any, default: nil

  def speaker_details(assigns) do
    assigns = assign(assigns, :key, "#{assigns.speaker.id}-#{assigns.activity.id}")

    ~H"""
    <div id={"speaker-details-#{@key}"} class={["flex flex-col gap-6 text-white lg:gap-5", @class]}>
      <.row>
        <:speaker><.speaker_info speaker={@speaker} /></:speaker>
        <:activity><.activity_info activity={@activity} /></:activity>
        <:action :if={@schedule_url}>
          <.link href={@schedule_url}>
            <.action_button
              variant="softer"
              title={gettext("Go to Schedule")}
              icon="hero-arrow-right"
              icon_pos="right"
              class="m-0! py-2!"
              title_class="text-base font-normal"
              tabindex="-1"
            />
          </.link>
        </:action>
      </.row>

      <.row>
        <:speaker><.socials :if={@speaker.socials} socials={@speaker.socials} /></:speaker>
        <:activity :if={@speaker.biography}>
          <.biography id={"speaker-bio-#{@key}"} text={@speaker.biography} />
        </:activity>
        <:action :if={@speaker.biography}>
          <.read_more_button target={"speaker-bio-#{@key}"} />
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
      <span>{format_time(@activity.time_start)}-{format_time(@activity.time_end)}</span>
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
      <.social platform="linkedin" profile={@socials.linkedin} />
      <.social platform="github" profile={@socials.github} />
      <.social platform="x" profile={@socials.x} />
      <.social platform="website" profile={@socials.website} />
    </div>
    """
  end

  attr :platform, :string, required: true
  attr :profile, :string, default: nil

  defp social(assigns) do
    ~H"""
    <.link
      :if={@profile not in [nil, ""]}
      href={social_media_link(@platform, @profile)}
      target="_blank"
      rel="noopener noreferrer"
    >
      <.action_button
        variant="standard"
        title={social_media_label(@platform)}
        icon={social_media_icon(@platform)}
        icon_pos="top"
        class="m-0! gap-1! px-3! py-1.5!"
        title_class="text-base font-normal"
        tabindex="-1"
      />
    </.link>
    """
  end

  attr :id, :string, required: true
  attr :text, :string, required: true

  defp biography(assigns) do
    ~H"""
    <div id={@id} class="relative h-20 overflow-hidden">
      <p class="whitespace-pre-line font-geist text-base leading-snug">{@text}</p>
      <div
        id={"#{@id}-fade"}
        class="pointer-events-none absolute inset-0 bg-linear-to-b from-black/60 to-black"
      />
    </div>
    """
  end

  attr :target, :string, required: true, doc: "id of the `biography/1` to expand"

  defp read_more_button(assigns) do
    assigns =
      assign(assigns,
        toggle:
          JS.toggle_class("h-20 overflow-hidden", to: "##{assigns.target}")
          |> JS.toggle(to: "##{assigns.target}-fade")
          |> JS.toggle(to: "##{assigns.target}-more")
          |> JS.toggle(to: "##{assigns.target}-less")
      )

    ~H"""
    <div id={"#{@target}-more"}>
      <.action_button
        variant="softer"
        title={gettext("Read about")}
        icon="hero-information-circle"
        class="m-0! py-2!"
        title_class="text-base font-normal"
        phx-click={@toggle}
      />
    </div>
    <div id={"#{@target}-less"} class="hidden">
      <.action_button
        variant="softer"
        title={gettext("Show less")}
        icon="hero-information-circle"
        class="m-0! py-2!"
        title_class="text-base font-normal"
        phx-click={@toggle}
      />
    </div>
    """
  end

  defp social_media_icon("github"), do: "fa-brand-github"
  defp social_media_icon("linkedin"), do: "fa-brand-linkedin"
  defp social_media_icon("x"), do: "fa-brand-x-twitter"
  defp social_media_icon("website"), do: "fa-globe-solid"

  defp social_media_label("github"), do: "GitHub"
  defp social_media_label("linkedin"), do: "LinkedIn"
  defp social_media_label("x"), do: gettext("X (formerly Twitter)")
  defp social_media_label("website"), do: gettext("Website")

  defp social_media_link("github", profile), do: "https://github.com/#{profile}"
  defp social_media_link("linkedin", profile), do: "https://linkedin.com/in/#{profile}"
  defp social_media_link("x", profile), do: "https://x.com/#{profile}"
  defp social_media_link("website", profile), do: profile

  defp format_time(time), do: Calendar.strftime(time, "%H:%M")
end
