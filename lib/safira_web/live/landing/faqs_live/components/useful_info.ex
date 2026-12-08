defmodule SafiraWeb.Landing.FAQLive.Components.UsefulInfo do
  @moduledoc false
  use SafiraWeb, :component
  import SafiraWeb.Components.Button
  import SafiraWeb.Landing.FAQLive.Components.DocumentModal

  attr :title, :string, required: true
  attr :title_icon, :string, default: nil
  attr :title_suffix, :string, default: nil
  attr :subtitle, :string, default: nil
  attr :basic, :boolean, default: true
  attr :modal_id, :string, required: true
  attr :modal_content, :string, default: nil
  attr :modal_sections, :list, default: []

  def useful_info(assigns) do
    ~H"""
    <div class={[
      "flex flex-col gap-6 p-7 sm:gap-8 sm:p-8 lg:gap-10 lg:p-11",
      if(@basic,
        do: "bg-dark-card",
        else: "bg-linear-to-b from-blue-landing-dark to-blue-landing"
      )
    ]}>
      <div class={[
        "flex flex-col gap-6",
        !@basic && "flex-1 justify-center"
      ]}>
        <div class="flex flex-wrap items-center gap-x-2 font-pixel text-xl leading-none sm:gap-x-3 sm:text-2xl lg:text-3xl">
          <span>{@title}</span>
          <img
            :if={@title_icon}
            src={@title_icon}
            alt=""
            class="h-6 shrink-0 sm:h-7 lg:h-12"
          />
          <span :if={@title_suffix}>{@title_suffix}</span>
        </div>
        <span
          :if={@subtitle not in [nil, ""]}
          class="font-geist text-sm leading-relaxed sm:text-base"
        >
          {@subtitle}
        </span>
      </div>
      <div class="flex flex-wrap items-center gap-x-4 gap-y-2 sm:gap-5">
        <.action_button
          type="button"
          phx-click={
            show_modal(@modal_id)
            |> JS.add_class("invisible", to: "#landing-bottom-navbar")
          }
          title={gettext("Open")}
          icon="hero-arrow-right"
          icon_pos="right"
          variant="softer"
          class="m-0! self-start! px-3! py-1.5! text-xs! sm:text-sm!"
          title_class="text-xs sm:text-sm"
        />
        <span class="font-geist text-xs text-light-muted sm:text-sm">
          {gettext("Portuguese only")}
        </span>
      </div>
    </div>
    <.document_modal
      id={@modal_id}
      title={
        if @title_suffix,
          do: "#{String.capitalize(@title)} #{String.capitalize(@title_suffix)}",
          else: @title
      }
      subtitle={@subtitle}
      content={@modal_content}
      sections={@modal_sections}
    />
    """
  end
end
