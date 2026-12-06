defmodule SafiraWeb.Components.Avatar do
  @moduledoc false
  use SafiraWeb, :component

  @gradients [
    "linear-gradient(135deg, #1300C4, #DC01DF)",
    "linear-gradient(45deg, #0A085D, #3A2CFF)",
    "linear-gradient(135deg, #3A2CFF, #6A0AD6)",
    "linear-gradient(45deg, #6A0AD6, #DC01DF)",
    "linear-gradient(135deg, #DC01DF, #B0006F)",
    "linear-gradient(45deg, #B0006F, #C4002A)",
    "linear-gradient(135deg, #C4002A, #6A0AD6)",
    "linear-gradient(45deg, #1300C4, #B0006F)"
  ]

  attr :src, :string, default: nil, doc: "The URL of the image to display."

  attr :size, :atom,
    values: [:xs, :sm, :md, :lg, :xl, :xxl],
    default: :md,
    doc: "The size of the avatars."

  attr :type, :atom,
    values: [:user, :company],
    default: :user,
    doc: "The type of entity associated with the avatar."

  attr :class, :string, default: nil, doc: "Additional classes to be added to the avatar."

  attr :name, :string, required: true, doc: "The name of the user."

  attr :link, :string, default: nil, doc: "The URL to link to when the avatar is clicked."

  def avatar(%{link: nil} = assigns) do
    ~H"""
    {inner_avatar(assigns)}
    """
  end

  def avatar(assigns) do
    ~H"""
    <.link navigate={@link}>
      {inner_avatar(assigns)}
    </.link>
    """
  end

  defp inner_avatar(assigns) do
    ~H"""
    <span class={generate_avatar_classes(assigns)}>
      <%= if @src do %>
        <img src={@src} class="h-full w-full rounded-full object-cover" />
      <% else %>
        <div
          class="flex items-center justify-center w-full h-full rounded-full font-pixel text-white"
          style={"background-image: #{generate_avatar_gradient(@name)}"}
        >
          <span>{get_name_initials(@name)}</span>
        </div>
      <% end %>
    </span>
    """
  end

  defp generate_avatar_classes(assigns) do
    [
      "safira-avatar",
      "safira-avatar--#{assigns.size}",
      "safira-avatar--#{assigns.type}",
      assigns.class
    ]
  end

  defp generate_avatar_gradient(name) do
    pos =
      name
      |> String.downcase()
      |> String.to_charlist()
      |> Enum.sum()
      |> rem(length(@gradients))

    Enum.at(@gradients, pos)
  end

  defp get_name_initials(name) do
    initials =
      case String.split(name, " ", trim: true) do
        [] -> ""
        [single] -> String.first(single)
        [first | rest] -> String.first(first) <> String.first(List.last(rest))
      end

    String.upcase(initials)
  end
end
