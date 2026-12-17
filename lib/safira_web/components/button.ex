defmodule SafiraWeb.Components.Button do
  @moduledoc """
  Button component.
  """
  use SafiraWeb, :component

  import SafiraWeb.CoreComponents

  attr :title, :string, default: ""
  attr :subtitle, :string, default: ""
  attr :subtitle_icon, :string, default: ""
  attr :icon, :string, default: ""
  attr :icon_class, :string, default: nil
  attr :icon_pos, :string, values: ["left", "right", "top", "bottom"], default: "left"
  attr :class, :string, default: ""
  attr :title_class, :string, default: ""
  attr :subtitle_class, :string, default: ""

  attr :variant, :string,
    values: ["standard", "softer", "highlight"],
    default: "standard"

  attr :rest, :global,
    include:
      ~w(csrf_token disabled download form href hreflang method name navigate patch referrerpolicy rel replace target type value autofocus tabindex),
    doc: "Arbitrary HTML or phx attributes."

  def action_button(assigns) do
    ~H"""
    <.button_element
      class={[
        "m-auto flex items-center justify-center gap-2 px-4.5 py-3.75 select-none cursor-pointer transition-colors duration-300 ease-in-out font-pixel text-xl font-semibold text-white disabled:cursor-not-allowed disabled:opacity-30",
        icon_position_class(@icon_pos),
        variant_class(@variant),
        @class
      ]}
      rest={@rest}
    >
      <.icon :if={@icon != ""} name={@icon} class={@icon_class} />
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
    </.button_element>
    """
  end

  defp button_element(%{rest: rest} = assigns) do
    if rest[:href] || rest[:navigate] || rest[:patch] do
      ~H"""
      <.link class={@class} {@rest}>{render_slot(@inner_block)}</.link>
      """
    else
      ~H"""
      <button class={@class} {@rest}>{render_slot(@inner_block)}</button>
      """
    end
  end

  defp icon_position_class("left"), do: "flex-row"
  defp icon_position_class("right"), do: "flex-row-reverse"
  defp icon_position_class("top"), do: "flex-col"
  defp icon_position_class("bottom"), do: "flex-col-reverse"

  @hover_glow "not-disabled:hover:bg-linear-to-t not-disabled:hover:from-accent/30 not-disabled:hover:to-accent/10 not-disabled:hover:to-50%"
  defp variant_class("highlight") do
    [
      "bg-linear-to-l/srgb from-blue-landing via-accent to-blue-landing",
      "motion-safe:animate-gradient-slide",
      "not-disabled:active:bg-black/40 not-disabled:active:bg-blend-multiply"
    ]
  end

  defp variant_class("standard") do
    [
      "border-2 border-blue-landing-dark",
      @hover_glow,
      "not-disabled:active:bg-linear-to-b not-disabled:active:from-blue-landing-dark not-disabled:active:to-blue-landing not-disabled:active:to-100%"
    ]
  end

  defp variant_class("softer") do
    [
      "border-2 border-white/20",
      @hover_glow,
      "not-disabled:active:bg-none not-disabled:active:bg-white/20 not-disabled:active:border-transparent"
    ]
  end
end
