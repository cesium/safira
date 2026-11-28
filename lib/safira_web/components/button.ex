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
  attr :icon_pos, :string, values: ["left", "right", "top"], default: "left"
  attr :class, :string, default: ""
  attr :title_class, :string, default: ""
  attr :subtitle_class, :string, default: ""

  attr :variant, :string,
    values: ["standard", "softer", "highlight", "default"],
    default: "default"

  attr :rest, :global,
    include:
      ~w(csrf_token download form href hreflang method name navigate patch referrerpolicy rel replace target type value autofocus tabindex),
    doc: "Arbitrary HTML or phx attributes."

  def action_button(assigns) do
    ~H"""
    <button
      class={[
        "m-auto flex items-center justify-center gap-2 select-none cursor-pointer transition-all duration-300 ease-in-out font-semibold disabled:cursor-not-allowed text-white",
        variant_styles(@variant),
        layout(@variant, @icon_pos),
        @class
      ]}
      disabled={@disabled}
      {@rest}
    >
      <div class={["flex flex-col items-center", @icon_pos == "right" && "max-w-full flex-none"]}>
        <p class={@title_class}>{@title}</p>
        <div
          :if={@subtitle != "" || @subtitle_icon != ""}
          class={["inline-flex items-center justify-center", @subtitle_icon != "" && "gap-2"]}
        >
          <.icon :if={@subtitle_icon != ""} name={"fa-" <> @subtitle_icon} class="size-3" />
          <p class={"text-base font-light #{@subtitle_class}"}>{@subtitle}</p>
        </div>
      </div>
      <.icon
        :if={@icon != ""}
        name={@icon}
        class={
          cond do
            @variant == "default" -> "order-first"
            @icon_pos == "right" -> "shrink-0"
            true -> nil
          end
        }
      />
    </button>
    """
  end

  defp layout("default", _), do: "flex-col"
  defp layout(_, "right"), do: "flex-row flex-wrap-reverse"
  defp layout(_, "left"), do: "flex-row-reverse flex-wrap"
  defp layout(_, "top"), do: "flex-col-reverse"
  defp layout(_, _), do: ""

  # Standard: electric blue border, purple glow on hover, solid blue fill when pressed
  defp variant_styles("standard") do
    "safira-button--blue-gradient-border border-2 border-transparent px-5 py-2.5 text-xl font-pixel disabled:opacity-60"
  end

  # Softer: subtle white/20 border, same purple glow on hover, neutral dark fill when pressed
  defp variant_styles("softer") do
    "safira-button--radial-glow border-2 border-white/20 px-5 py-2.5 text-xl font-pixel " <>
      "active:bg-white/20 active:border-transparent " <>
      "disabled:opacity-60"
  end

  # Highlight: gradient fill from dark navy to accent magenta, no visible border
  defp variant_styles("highlight") do
    "safira-button--highlight px-5 py-2.5 text-xl font-pixel disabled:opacity-60"
  end

  # Default (legacy): the original large arcade-style button
  defp variant_styles(_) do
    "h-20 w-full border-2 border-light/80 rounded-2xl uppercase text-2xl font-semibold " <>
      "hover:shadow-[0_0_20px_1px] shadow-accent/50 hover:border-transparent hover:bg-accent hover:text-primary " <>
      "disabled:hover:border-light/80 disabled:hover:bg-transparent disabled:hover:text-white " <>
      "disabled:hover:shadow-none disabled:bg-light/20 disabled:opacity-75"
  end
end
