defmodule SafiraWeb.StaffRoles do
  @moduledoc false

  import Phoenix.LiveView

  def on_mount(scope, _params, _session, socket) do
    case authorize_action(scope, socket) do
      {:cont, socket} ->
        {:cont,
         attach_hook(socket, :check_permissions, :handle_params, fn _params, _uri, socket ->
           authorize_action(scope, socket)
         end)}

      {:halt, socket} ->
        {:halt, socket}
    end
  end

  def has_permission?(%{staff: %{role: %{permissions: user_permissions}}}, required_permissions)
      when is_map(required_permissions) do
    Enum.all?(required_permissions, fn {scope_key, scope_values} ->
      values = Map.get(user_permissions, scope_key, [])
      Enum.all?(scope_values, &(&1 in values))
    end)
  end

  def has_permission?(_user, _required_permissions), do: false

  defp authorize_action(scope, socket) do
    user = socket.assigns.current_user
    live_action = socket.assigns.live_action

    case Keyword.get(scope, live_action) do
      nil ->
        {:cont, socket}

      required_permissions ->
        if has_permission?(user, required_permissions) do
          {:cont, socket}
        else
          {:halt,
           socket
           |> put_flash(:error, "You are not authorized to access this page.")
           |> redirect(to: "/dashboard/scanner")}
        end
    end
  end
end
