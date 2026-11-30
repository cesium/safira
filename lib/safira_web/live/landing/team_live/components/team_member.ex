defmodule SafiraWeb.TeamMembercomponent do
  @moduledoc """
  Team member card component.
  """
  use SafiraWeb, :component

  attr :member, :map, required: true
  attr :team_name, :string, required: true
  attr :show_heading, :boolean, default: false

  def team_member(assigns) do
    ~H"""
    <div>
      <div class="h-10 mt-1 mb-1">
        <h2
          :if={@show_heading}
          class="text-base sm:text-lg lg:text-3xl font-pixel-grid text-white font-light"
        >
          {@team_name}
        </h2>
      </div>
      <div class="relative aspect-188/220 overflow-hidden">
        <img
          src={
            if @member.image,
              do: Uploaders.Member.url({@member.image, @member}, :original, signed: true),
              else: "/images/team/placeholder.png"
          }
          alt={"#{@member.name}'s photo"}
          width="188"
          height="220"
          class="absolute inset-0 size-full object-cover"
        />
        <div class="absolute inset-x-0 bottom-0 bg-linear-to-t from-black/80 via-black/35 to-transparent px-2.5 pb-2.5 lg:px-5 lg:pb-5 pt-10">
          <p class="font-pixel-grid text-xs sm:text-sm lg:text-xl text-white font-semibold leading-tight">
            {@member.name}
          </p>
          <p class="hidden lg:block font-pixel-grid text-xs lg:text-base text-white/70 font-regular mt-1">
            {@team_name}
          </p>
        </div>
      </div>
    </div>
    """
  end
end
