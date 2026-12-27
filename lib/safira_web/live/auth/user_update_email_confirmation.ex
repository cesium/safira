defmodule SafiraWeb.UserUpdateEmailConfirmation do
  @moduledoc """
  A live view where the new email is confirmed an updated, over the token passed in the URL.
  """
  use SafiraWeb, :live_view

  alias Safira.Accounts

  def mount(%{"token" => token}, _session, socket) do
    user = socket.assigns.current_user

    socket =
      case Accounts.update_user_email(user, token) do
        :ok ->
          put_flash(socket, :success, "Email changed successfully.")

        :error ->
          put_flash(socket, :error, "Email change link is invalid or it has expired.")
      end

    {:ok,
     socket
     |> push_navigate(to: "/#{get_base_path_by_user_type(user)}/profile_settings")}
  end
end
