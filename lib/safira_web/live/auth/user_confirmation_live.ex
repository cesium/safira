defmodule SafiraWeb.UserConfirmationLive do
  use SafiraWeb, :auth_view

  alias Safira.Accounts

  import SafiraWeb.UserAuth.Components.AuthPanel

  def render(%{live_action: :edit} = assigns) do
    ~H"""
    <.auth_panel
      id="user-email-confirmed"
      phx-hook="Redirect"
      title={gettext("Email address has been verified!")}
    >
      <:description>
        <p>{gettext("Your account has been activated successfully.")}</p>
        <p class="mt-2">{gettext("Redirecting you to the app...")}</p>
      </:description>

      <:actions>
        <.auth_button
          title={gettext("Go to the app")}
          navigate={~p"/app"}
        />
      </:actions>
    </.auth_panel>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, assign(socket, :page_title, gettext("Verify your email"))}
  end

  def handle_params(%{"token" => token}, _url, socket) do
    confirm_account(token, socket)
  end

  # Do not log in the user after confirmation to avoid a
  # leaked token giving the user access to the account.
  def confirm_account(token, socket) do
    case Accounts.confirm_user(token) do
      {:ok, _} ->
        {:noreply,
         socket
         |> put_flash(:success, "User confirmed successfully.")
         |> push_event("redirect", %{url: ~p"/app", time: 1200})}

      :error ->
        # If there is a current user and the account was already confirmed,
        # then odds are that the confirmation link was already visited, either
        # by some automation or by the user themselves, so we redirect without
        # a warning message.
        case socket.assigns do
          %{current_user: %{confirmed_at: confirmed_at}} when not is_nil(confirmed_at) ->
            {:noreply, push_event(socket, "redirect", %{url: ~p"/", time: 1200})}

          %{} ->
            {:noreply,
             socket
             |> put_flash(:error, "User confirmation link is invalid or it has expired.")
             |> push_event("redirect", %{url: ~p"/app", time: 1200})}
        end
    end
  end
end
