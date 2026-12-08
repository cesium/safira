defmodule SafiraWeb.Landing.FAQLive.Components.DocumentModal do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Markdown

  attr :id, :string, required: true
  attr :title, :string, required: true
  attr :content, :string, required: true

  def document_modal(assigns) do
    ~H"""
    <.modal
      id={@id}
      close_button={false}
      backdrop_class="bg-transparent transition-opacity"
      content_wrapper_class="h-dvh w-full max-w-none"
      content_class="flex h-full min-h-0 flex-col"
      z_index_class="z-40"
      body_class="relative h-dvh w-full overflow-hidden bg-black/50 px-12 py-12 text-white backdrop-blur-xl md:px-20 md:py-16"
      on_cancel={JS.remove_class("invisible", to: "#landing-bottom-navbar")}
    >
      <.link href="/" aria-label={gettext("Go to homepage")} class="mb-8 self-start">
        <img src={~p"/images/sei-logo.svg"} alt="SEI" class="h-8 w-auto" />
      </.link>
      <h2 id={"#{@id}-title"} class="font-pixel mb-6 text-2xl sm:text-4xl">
        {@title}
      </h2>
      <div class="min-h-0 flex-1 overflow-y-auto overscroll-contain pr-2 pb-20 font-geist text-sm sm:text-base">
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
