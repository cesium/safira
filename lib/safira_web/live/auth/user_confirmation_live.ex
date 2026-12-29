defmodule SafiraWeb.UserConfirmationLive do
  use SafiraWeb, :auth_view

  alias Safira.Accounts

  import SafiraWeb.UserAuth.Components.AuthPanel

  @redirect_delay_ms 4000

  @impl true
  def render(%{status: :verifying} = assigns) do
    ~H"""
    <.auth_panel title={gettext("Verifying your email address...")} />
    """
  end

  def render(%{status: :verified} = assigns) do
    ~H"""
    <.auth_panel
      id="user-email-confirmed"
      phx-hook="Redirect"
      title={gettext("Email address has been verified!")}
    >
      <div class="flex flex-1 flex-col justify-between gap-10 pt-5 font-geist text-base leading-relaxed">
        <p>{gettext("Your account has been activated successfully.")}</p>
        <p class="text-white/70">{gettext("Redirecting you to the app...")}</p>
      </div>

      <:actions>
        <.auth_button title={gettext("Go to the app")} navigate={~p"/app"} />
      </:actions>
    </.auth_panel>
    """
  end

  def render(%{status: :invalid} = assigns) do
    ~H"""
    <.auth_panel title={gettext("We couldn't verify your email address")}>
      <div class="flex flex-1 flex-col justify-between gap-10 pt-5 font-geist text-base leading-relaxed">
        <p>{gettext("This link is invalid or has expired.")}</p>
        <p class="text-white/70">
          {gettext("If you have already verified your account, you can simply log in.")}
        </p>
      </div>

      <:actions>
        <.auth_button title={gettext("Get a new link")} navigate={~p"/users/confirm"} />
        <.auth_button title={gettext("Log in")} variant="softer" navigate={~p"/users/log_in"} />
      </:actions>
    </.auth_panel>
    """
  end

  @impl true
  def mount(%{"token" => token}, _session, socket) do
    socket = assign(socket, :page_title, gettext("Verify your email"))

    if connected?(socket) do
      {:ok, confirm_account(socket, token)}
    else
      {:ok, assign(socket, :status, :verifying)}
    end
  end

  # Do not log in the user after confirmation to avoid a
  # leaked token giving the user access to the account.
  defp confirm_account(socket, token) do
    case Accounts.confirm_user(token) do
      {:ok, _} ->
        assign_verified(socket)

      :error ->
        # If there is a current user and the account was already confirmed,
        # then odds are that the confirmation link was already visited, either
        # by some automation or by the user themselves, so we redirect without
        # a warning message.
        case socket.assigns do
          %{current_user: %{confirmed_at: confirmed_at}} when not is_nil(confirmed_at) ->
            assign_verified(socket)

          _ ->
            assign(socket, :status, :invalid)
        end
    end
  end

  defp assign_verified(socket) do
    socket
    |> assign(:status, :verified)
    |> push_event("redirect", %{url: ~p"/app", time: @redirect_delay_ms})
  end
end
