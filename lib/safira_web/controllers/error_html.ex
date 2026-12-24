defmodule SafiraWeb.ErrorHTML do
  @moduledoc """
  This module is invoked by your endpoint in case of errors on HTML requests.

  See config/config.exs.
  """
  use SafiraWeb, :html

  import SafiraWeb.Components.{Button, Metaballs}

  embed_templates "error_html/*"

  @font_variants [80, 20, 40]

  attr :status, :string, required: true
  attr :message, :string, required: true

  defp error_page(assigns) do
    assigns = assign(assigns, :digits, Enum.zip(String.graphemes(assigns.status), @font_variants))

    ~H"""
    <div class="text-light font-mono relative min-h-screen flex flex-col px-6.5 py-10 md:px-15">
      <.metaballs dimmed />

      <header>
        <.link href="/" class="select-none">
          <img src={~p"/images/sei-logo.svg"} alt="SEI Logo" class="h-7 w-auto 2xl:h-8" />
        </.link>
      </header>

      <main class="flex flex-1 flex-col items-center justify-center py-12">
        <section class="flex w-full max-w-3xl flex-col items-start gap-6 bg-black p-7 md:p-12 2xl:p-14">
          <p
            role="img"
            aria-label={@status}
            class="flex font-pixel text-8xl text-accent md:text-9xl"
          >
            <span :for={{digit, shape} <- @digits} style={"font-variation-settings: 'ELSH' #{shape}"}>
              {digit}
            </span>
          </p>
          <h1 class="font-pixel text-3xl md:text-5xl">{@message}</h1>
          <.action_button
            title={gettext("Back to homepage")}
            href="/"
            icon="hero-arrow-left"
            icon_class="size-4.5 2xl:size-5"
            class="mx-0 mt-4 py-2.25! 2xl:py-2.5!"
            title_class="text-sm font-normal 2xl:text-base"
          />
        </section>
      </main>
    </div>
    """
  end
end
