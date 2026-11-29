defmodule SafiraWeb.Teamcomponent do
  @moduledoc """
  Team component.
  """
  use SafiraWeb, :component

  attr :team_name, :string, required: true
  attr :members, :list, required: true

  def team(assigns) do
    ~H"""
    <div class="text-left">
      <h2 class="text-2xl font-pixel-grid text-white font-light mb-4">{@team_name}</h2>
      <div class="grid grid-cols-3 mb-10">
        <div :for={member <- @members} class="flex flex-col items-start">
          <img
            src={
              if member.image,
                do: Uploaders.Member.url({member.image, member}, :original, signed: true),
                else: "/images/team/placeholder.png"
            }
            alt={"#{member.name}'s photo"}
            width="188"
            height="220"
          />
          <p class="font-pixel-grid text-lg text-white font-regular mb-1">{member.name}</p>
          <p class="font-pixel-grid text-sm text-white/50 font-regular">{@team_name}</p>
        </div>
      </div>
    </div>
    """
  end
end
