defmodule SafiraWeb.Landing.FAQLive.Components.SurvivalGuideSections do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.Markdown

  @sections [
    %{
      id: "badges",
      title: "Learn about Badges",
      description:
        "Get to know everything about how you collect badges and use them to win prizes.",
      icon: "hero-star",
      file: "survival_guide_badges.md"
    },
    %{
      id: "tokens",
      title: "Tokens, SEI's digital currency",
      description: "Learn about tokens, how to win them and how to spend them.",
      icon: "hero-currency-dollar",
      file: "survival_guide_tokens.md"
    },
    %{
      id: "talks-workshops",
      title: "Talks, Workshops and Panel Discussions",
      description:
        "Some obvious things may not be so obvious. Read up on how these activities work.",
      icon: "hero-chat-bubble-left-right",
      file: "survival_guide_talks_workshops.md"
    },
    %{
      id: "networking",
      title: "Networking Zone",
      description:
        "During the whole event, our Sponsors will have stands for you to visit. The calendar is here.",
      icon: "hero-user-group",
      file: "survival_guide_networking.md"
    },
    %{
      id: "contests-challenges",
      title: "Contests & Challenges",
      description: "The rundown of the rules and rewards of all the side hustles you can chase.",
      icon: "hero-trophy",
      file: "survival_guide_contests_challenges.md"
    }
  ]

  def load_sections do
    docs_path = Path.join(:code.priv_dir(:safira), "static/docs")

    Enum.map(@sections, fn section ->
      content = File.read!(Path.join(docs_path, section.file))

      section
      |> Map.delete(:file)
      |> Map.put(:content, content)
    end)
  end

  attr :modal_id, :string, required: true
  attr :sections, :list, required: true
  attr :title, :string, required: true
  attr :subtitle, :string, default: nil

  def survival_guide_sections(assigns) do
    ~H"""
    <div
      id={"#{@modal_id}-overview"}
      class="scrollbar-hide min-h-0 flex-1 overflow-y-auto overscroll-contain pr-2 pb-20 pt-10 md:pt-12"
    >
      <h2 id={"#{@modal_id}-title"} class="font-pixel mb-6 text-2xl sm:text-4xl">
        {@title}
      </h2>
      <p :if={@subtitle} class="mb-10 max-w-5xl font-geist text-sm leading-relaxed sm:text-base">
        {@subtitle}
      </p>
      <div class="grid grid-cols-1 gap-x-10 gap-y-8 md:grid-cols-2">
        <button
          :for={section <- @sections}
          type="button"
          class="group flex items-stretch gap-4 text-left text-white"
          phx-click={
            JS.add_class("hidden", to: "##{@modal_id}-overview")
            |> JS.remove_class("hidden", to: "##{@modal_id}-section-#{section.id}")
          }
        >
          <span class="flex size-20 shrink-0 items-center justify-end overflow-hidden bg-linear-to-br from-blue-landing to-blue-landing-dark text-accent md:size-24">
            <.icon
              name={section.icon}
              class="size-full shrink-0 translate-x-7 sm:translate-x-8 md:translate-x-9"
            />
          </span>
          <span class="flex h-20 min-w-0 flex-1 flex-col gap-2 md:h-24">
            <span class="flex h-7 min-w-0 items-center gap-2 font-pixel text-xl md:h-8 md:text-2xl">
              <span class="truncate group-hover:text-accent">{section.title}</span>
              <.icon
                name="hero-arrow-right"
                class="size-5 shrink-0 transition-transform group-hover:translate-x-1"
              />
            </span>
            <span class="line-clamp-2 overflow-hidden font-geist text-sm leading-5 text-white/80 md:text-base md:leading-6">
              {section.description}
            </span>
          </span>
        </button>
      </div>
    </div>
    <div
      :for={section <- @sections}
      id={"#{@modal_id}-section-#{section.id}"}
      class="scrollbar-hide -mt-12 hidden min-h-0 flex-1 overflow-y-auto overscroll-contain pr-2 pb-20 font-geist text-sm sm:text-base md:-mt-16"
    >
      <div class="mx-auto w-full max-w-5xl">
        <div class="mb-8 flex min-h-32 items-end justify-end overflow-hidden bg-linear-to-br from-blue-landing to-blue-landing-dark pr-10 text-accent sm:mb-10 sm:min-h-40 sm:pr-16 md:min-h-60 md:pr-25">
          <.icon
            name={section.icon}
            class="size-24 translate-y-6 sm:size-30 sm:translate-y-8 md:size-50 md:translate-y-12"
          />
        </div>
        <button
          type="button"
          class="mb-4 flex items-center gap-3 font-pixel text-2xl text-white hover:text-accent sm:gap-4 sm:text-3xl lg:gap-6 lg:text-5xl"
          phx-click={
            JS.add_class("hidden", to: "##{@modal_id}-section-#{section.id}")
            |> JS.remove_class("hidden", to: "##{@modal_id}-overview")
          }
        >
          <.icon name="hero-arrow-left" class="size-5 shrink-0 sm:size-6 lg:size-8" />
          {section.title}
        </button>
        <p class="mb-10 max-w-2xl font-pixel-grid text-sm text-white/80 sm:text-base">
          {section.description}
        </p>
        <.markdown content={section.content} />
      </div>
    </div>
    """
  end
end
