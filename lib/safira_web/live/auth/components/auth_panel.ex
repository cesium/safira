defmodule SafiraWeb.UserAuth.Components.AuthPanel do
  @moduledoc """
  Auth pages shared layout components.
  """
  use SafiraWeb, :component

  import SafiraWeb.Components.Button

  attr :title, :string, required: true
  attr :back, :string, default: nil

  attr :fit_title, :boolean,
    default: false,
    doc: "sizes the panel to its title, for titles too long for the default width"

  attr :rest, :global

  slot :description
  slot :inner_block
  slot :actions

  def auth_panel(assigns) do
    ~H"""
    <section
      class={[
        "mx-auto flex flex-col gap-3 bg-black p-7 md:min-h-115 lg:min-h-97 2xl:min-h-110 2xl:p-9",
        if(@fit_title, do: "w-fit", else: "w-full max-w-104 md:max-w-3xl")
      ]}
      {@rest}
    >
      <div class="flex flex-col gap-2.5">
        <div class="flex items-center gap-3">
          <.link :if={@back} navigate={@back} aria-label={gettext("Back")} class="hover:text-accent">
            <.icon name="hero-arrow-left" class="size-6" />
          </.link>
          <h2 class="font-pixel text-3xl 2xl:text-4xl">{@title}</h2>
        </div>

        <div
          :if={@description != []}
          class="font-geist text-sm leading-relaxed contain-inline-size 2xl:text-base"
        >
          {render_slot(@description)}
        </div>
      </div>

      {render_slot(@inner_block)}

      <.actions :if={@actions != []}>{render_slot(@actions)}</.actions>
    </section>
    """
  end

  attr :for, :any, required: true
  attr :rest, :global, include: ~w(action method)

  slot :inner_block, required: true
  slot :actions

  def auth_form(assigns) do
    ~H"""
    <.form for={@for} class="flex flex-1 flex-col gap-1.5" {@rest}>
      {render_slot(@inner_block)}
      <.actions :if={@actions != []}>{render_slot(@actions)}</.actions>
    </.form>
    """
  end

  attr :field, Phoenix.HTML.FormField, required: true
  attr :label, :string, required: true
  attr :type, :string, default: "text"
  attr :class, :any, default: nil
  attr :rest, :global, include: ~w(autocomplete required)

  def auth_input(assigns) do
    errors =
      if Phoenix.Component.used_input?(assigns.field),
        do: Enum.map(assigns.field.errors, &translate_error/1),
        else: []

    assigns = assign(assigns, :errors, errors)

    ~H"""
    <div class={@class}>
      <label for={@field.id} class="sr-only">{@label}</label>
      <input
        type={@type}
        id={@field.id}
        name={@field.name}
        value={Phoenix.HTML.Form.normalize_value(@type, @field.value)}
        placeholder={@label}
        class={[
          "block w-full border-2 bg-transparent px-4 py-3 font-pixel text-sm text-white 2xl:px-5 2xl:py-3.5 2xl:text-base placeholder:text-white/50 focus:ring-0 focus:outline-none",
          if(@errors == [],
            do: "border-white/20 focus:border-white/60",
            else: "border-rose-400 focus:border-rose-400"
          )
        ]}
        {@rest}
      />
      <.error :for={msg <- @errors}>{msg}</.error>
    </div>
    """
  end

  attr :field, Phoenix.HTML.FormField, required: true
  attr :rest, :global, include: ~w(required)

  slot :inner_block, required: true

  def auth_checkbox(assigns) do
    ~H"""
    <label class="flex cursor-pointer items-center gap-3 text-xs 2xl:text-sm">
      <input type="hidden" name={@field.name} value="false" />
      <input
        type="checkbox"
        id={@field.id}
        name={@field.name}
        value="true"
        checked={Phoenix.HTML.Form.normalize_value("checkbox", @field.value)}
        class="size-5 2xl:size-6 shrink-0 cursor-pointer rounded-none border-2 border-white/20 bg-transparent text-blue-landing transition-colors hover:border-white/40 checked:border-blue-landing-dark focus:ring-0 focus:ring-offset-0"
        {@rest}
      />
      <span>{render_slot(@inner_block)}</span>
    </label>
    """
  end

  attr :title, :string, required: true
  attr :variant, :string, default: "standard"

  attr :rest, :global, include: ~w(disabled form href method name navigate patch type value)

  def auth_button(assigns) do
    ~H"""
    <.action_button
      title={@title}
      variant={@variant}
      icon="hero-arrow-right"
      icon_pos="right"
      icon_class="size-4.5 2xl:size-5"
      class="mx-0 py-2.25! 2xl:py-2.5!"
      title_class="font-pixel text-sm font-normal 2xl:text-base"
      {@rest}
    />
    """
  end

  slot :inner_block, required: true

  defp actions(assigns) do
    ~H"""
    <div class="mt-auto flex flex-wrap gap-2 pt-10">
      {render_slot(@inner_block)}
    </div>
    """
  end
end
