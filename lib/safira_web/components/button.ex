defmodule SafiraWeb.Components.Button do
  @moduledoc """
  Button component.
  """
  use SafiraWeb, :component

  import SafiraWeb.CoreComponents

  attr :title, :string, default: ""
  attr :subtitle, :string, default: ""
  attr :subtitle_icon, :string, default: ""
  attr :disabled, :boolean, default: false
  attr :icon, :string, default: ""
  attr :icon_pos, :string, values: ["left", "right", "top", "bottom"], default: "left"
  attr :class, :string, default: ""
  attr :title_class, :string, default: ""
  attr :subtitle_class, :string, default: ""

  attr :variant, :string,
    values: ["standard", "softer", "highlight"],
    default: "standard"

  attr :rest, :global,
    include:
      ~w(csrf_token download form href hreflang method name navigate patch referrerpolicy rel replace target type value autofocus tabindex),
    doc: "Arbitrary HTML or phx attributes."

  def action_button(assigns) do
    ~H"""
    <button
      class={[
        "m-auto flex items-center justify-center gap-2 px-4.5 py-3.75 select-none cursor-pointer transition-colors duration-300 ease-in-out font-pixel text-xl font-semibold text-white disabled:cursor-not-allowed disabled:opacity-30",
        icon_position_class(@icon_pos),
        variant_class(@variant),
        @class
      ]}
      disabled={@disabled}
      {@rest}
    >
      <.icon :if={@icon != ""} name={@icon} />
      <div class="flex flex-col items-center">
        <p class={@title_class}>{@title}</p>
        <div
          :if={@subtitle != "" || @subtitle_icon != ""}
          class="inline-flex items-center justify-center gap-2"
        >
          <.icon :if={@subtitle_icon != ""} name={"fa-" <> @subtitle_icon} class="size-3" />
          <p class={["text-base font-light", @subtitle_class]}>{@subtitle}</p>
        </div>
      </div>
    </button>
    """
  end

  defp icon_position_class("left"), do: "flex-row"
  defp icon_position_class("right"), do: "flex-row-reverse"
  defp icon_position_class("top"), do: "flex-col"
  defp icon_position_class("bottom"), do: "flex-col-reverse"

  @hover_glow "enabled:hover:bg-linear-to-t enabled:hover:from-accent/30 enabled:hover:to-accent/10 enabled:hover:to-50%"
  defp variant_class("highlight") do
    [
      "bg-linear-to-l/srgb from-blue-landing via-accent to-blue-landing",
      "motion-safe:animate-gradient-slide",
      "enabled:active:bg-black/40 enabled:active:bg-blend-multiply"
    ]
  end

  defp variant_class("standard") do
    [
      "border-2 border-blue-landing-dark",
      @hover_glow,
      "enabled:active:bg-linear-to-b enabled:active:from-blue-landing-dark enabled:active:to-blue-landing enabled:active:to-100%"
    ]
  end

  defp variant_class("softer") do
    [
      "border-2 border-white/20",
      @hover_glow,
      "enabled:active:bg-none enabled:active:bg-white/20 enabled:active:border-transparent"
    ]
  end
end
