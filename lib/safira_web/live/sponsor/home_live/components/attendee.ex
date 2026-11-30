defmodule SafiraWeb.Sponsor.HomeLive.Components.Attendee do
  @moduledoc """
  Vault item component.
  """
  use SafiraWeb, :component

  import SafiraWeb.Helpers
  import SafiraWeb.Components.Avatar

  attr :id, :string, required: true
  attr :name, :string, required: true
  attr :handle, :string, required: true
  attr :image, :string, default: nil
  attr :cv, :string

  def attendee(assigns) do
    ~H"""
    <li
      id={@id}
      class="rounded-2xl border border-lightShade bg-light p-3 text-center"
    >
      <div class="mx-auto w-fit">
        <.avatar size={:lg} handle={@handle} src={@image} />
      </div>

      <p class="mt-3 font-semibold text-dark dark:text-light">
        {short_name(@name)}
      </p>

      <p class="text-sm text-darkMuted dark:text-lightMuted">
        @{String.trim_leading(@handle, "@")}
      </p>

      <div class="my-3 border-t border-lightShade dark:border-darkShade"></div>
      <div class="h-8">
        <.link
          :if={not is_nil(@cv)}
          href={@cv}
          target="_blank"
          class="flex h-full w-full items-center justify-center gap-2 rounded-lg border border-lightShade bg-lightShade/30 px-4 font-semibold text-sm hover:bg-lightShade/60"
          title={gettext("Download CV")}
          aria-label={gettext("Download CV")}
        >
          <.icon name="hero-document-arrow-down" class="h-5 w-5" />
          <span>{gettext("Download CV")}</span>
        </.link>

        <p
          :if={is_nil(@cv)}
          class="flex h-full w-full items-center justify-center rounded-lg  px-4 text-sm text-darkMuted dark:text-lightMuted"
        >
          {gettext("No CV uploaded")}
        </p>
      </div>
    </li>
    """
  end
end
