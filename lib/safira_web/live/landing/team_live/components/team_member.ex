defmodule SafiraWeb.TeamMemberComponent do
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
      <h2
        :if={@show_heading}
        class="text-base sm:text-lg lg:text-3xl font-pixel-grid text-white py-1 font-light"
      >
        {@team_name}
      </h2>
      <div class="relative aspect-188/220 overflow-hidden">
        <img
          src={
            if @member.image,
              do: Uploaders.Member.url({@member.image, @member}, :original, signed: true),
              else: "/images/team/placeholder.png"
          }
          loading="lazy"
          alt={"#{@member.name}'s photo"}
          width="188"
          height="220"
          class="absolute inset-0 size-full object-cover"
        />
        <div class="absolute inset-0 flex flex-col justify-end bg-linear-to-t from-black/70 to-transparent p-2.5 lg:p-4">
          <p class="font-pixel-grid text-xs sm:text-sm lg:text-xl text-white font-semibold leading-tight">
            {@member.name}
          </p>
          <p class="hidden lg:block font-pixel-grid text-xs lg:text-base text-white/70 mt-1">
            {@team_name}
          </p>
        </div>
      </div>
    </div>
    """
  end
end
