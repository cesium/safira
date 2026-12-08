defmodule SafiraWeb.Landing.FAQLive.Components.DocumentModal do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Markdown
  import SafiraWeb.Landing.FAQLive.Components.SurvivalGuideSections

  attr :id, :string, required: true
  attr :title, :string, required: true
  attr :subtitle, :string, default: nil
  attr :content, :string, default: nil
  attr :sections, :list, default: []

  def document_modal(assigns) do
    ~H"""
    <.modal
      id={@id}
      close_button={false}
      backdrop_class="bg-transparent transition-opacity"
      content_wrapper_class="h-dvh w-full max-w-none"
      content_class="flex h-full min-h-0 flex-col"
      z_index_class="z-40"
      body_class="relative h-dvh w-full overflow-hidden bg-black/70 px-12 py-12 text-white backdrop-blur-xl md:px-20 md:py-16"
      on_cancel={JS.remove_class("invisible", to: "#landing-bottom-navbar")}
    >
      <.link
        href="/"
        aria-label={gettext("Go to homepage")}
        class="absolute left-12 top-6 z-50 md:left-20 md:top-8"
      >
        <img src={~p"/images/sei-logo.svg"} alt="SEI" class="h-8 w-auto" />
      </.link>
      <.survival_guide_sections
        :if={@sections != []}
        modal_id={@id}
        sections={@sections}
        title={@title}
        subtitle={@subtitle}
      />
      <div
        :if={@sections == []}
        class="min-h-0 flex-1 overflow-y-auto overscroll-contain pr-2 pb-20 pt-10 font-geist text-sm sm:text-base md:pt-12"
      >
        <h2 id={"#{@id}-title"} class="font-pixel mb-6 text-2xl sm:text-4xl">
          {@title}
        </h2>
        <p :if={@subtitle} class="mb-10 max-w-5xl font-geist text-sm leading-relaxed sm:text-base">
          {@subtitle}
        </p>
        <.markdown content={@content} />
      </div>
      <button
        type="button"
        class="absolute bottom-9 left-1/2 z-40 flex -translate-x-1/2 items-center justify-center gap-2 font-geist text-sm text-white hover:text-accent"
        phx-click={JS.exec("data-cancel", to: "##{@id}")}
      >
        <.icon name="hero-x-mark" class="size-4" />
        {gettext("Close")}
      </button>
    </.modal>
    """
  end
end
