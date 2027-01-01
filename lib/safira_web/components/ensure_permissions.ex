defmodule SafiraWeb.Components.EnsurePermissions do
  @moduledoc false
  use SafiraWeb, :component

  attr :user, :map, required: true, doc: "The current user."
  attr :permissions, :map, required: true, doc: "The permissions required to render the content."

  slot :inner_block,
    required: true,
    doc: "content that will only be shown when the staff has the required permissions."

  def ensure_permissions(assigns) do
    ~H"""
    <%= if verify_permissions(@user, @permissions) do %>
      {render_slot(@inner_block)}
    <% end %>
    """
  end

  def verify_permissions(user, permissions) do
    SafiraWeb.StaffRoles.has_permission?(user, permissions)
  end
end
