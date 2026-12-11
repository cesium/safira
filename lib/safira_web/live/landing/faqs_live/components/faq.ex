defmodule SafiraWeb.Landing.FAQLive.Components.Faq do
  @moduledoc false
  use SafiraWeb, :component

  attr :id, :string, required: true
  attr :question, :string, required: true
  attr :answer, :string, required: true

  def faq(assigns) do
    ~H"""
    <div
      id={@id}
      class="min-h-52 w-48 shrink-0 overflow-hidden bg-dark-card p-5 text-white transition-[width] duration-300 sm:p-6"
    >
      <div id={"faq-content-#{@id}"} class="grid min-h-40 grid-cols-1 items-stretch gap-4">
        <h2 class="font-pixel select-none text-base md:text-xl">
          {@question}
        </h2>
        <div
          id={"faq-answer-#{@id}"}
          class="scrollbar-hide max-h-40 overflow-y-auto font-geist text-sm"
          style="display: none;"
        >
          <p>{@answer}</p>
        </div>
        <button
          type="button"
          class="self-end justify-self-end text-white transition-transform hover:scale-110"
          aria-label={gettext("Toggle answer")}
          phx-click={
            JS.toggle(
              to: "#faq-answer-#{@id}",
              in: {"", "opacity-0", "opacity-100"},
              out: {"", "opacity-100", "opacity-0"}
            )
            |> JS.toggle_class("w-full", to: "##{@id}")
            |> JS.toggle_class("sm:w-120", to: "##{@id}")
            |> JS.toggle_class("grid-cols-[1fr_1.5fr_auto]", to: "#faq-content-#{@id}")
            |> JS.toggle_class("gap-6", to: "#faq-content-#{@id}")
            |> JS.toggle(to: "#faq-answer-toggle-show-#{@id}")
            |> JS.toggle(to: "#faq-answer-toggle-hide-#{@id}")
          }
        >
          <span id={"faq-answer-toggle-show-#{@id}"}>
            <.icon name="hero-chevron-right" class="size-6 sm:size-7" />
          </span>
          <span id={"faq-answer-toggle-hide-#{@id}"} style="display: none;">
            <.icon name="hero-chevron-left" class="size-6 sm:size-7" />
          </span>
        </button>
      </div>
    </div>
    """
  end
end
