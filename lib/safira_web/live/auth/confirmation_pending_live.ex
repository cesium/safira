defmodule SafiraWeb.ConfirmationPendingLive do
  use SafiraWeb, :auth_view

  alias Safira.Accounts

  import SafiraWeb.UserAuth.Components.AuthPanel

  @delay_between_emails 30

  @impl true
  def render(assigns) do
    ~H"""
    <.auth_panel title={gettext("We need to verify your email address!")} fit_title>
      <:description>
        <p>
          {gettext("We have sent an email to")}
          <span class="break-all font-pixel text-accent/80">{@current_user.email}</span>
          {gettext("containing instructions on how to verify your account.")}
        </p>
        <p class="mt-2">
          {gettext("If you don't see it, you may need to check your spam folder.")}
        </p>
        <p class="mt-2">
          {gettext("Still can't find it? Need help? Contact us at")}
          <span class="break-all font-pixel text-accent/80">geral@seium.org</span>.
        </p>
      </:description>

      <:actions>
        <.auth_button
          title={gettext("Re-send verification email")}
          phx-click="resend"
        />
      </:actions>
    </.auth_panel>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    if is_nil(socket.assigns.current_user.confirmed_at) do
      {:ok, assign(socket, last_sent: nil, page_title: gettext("Verify your email"))}
    else
      {:ok, socket |> push_navigate(to: ~p"/app")}
    end
  end

  @impl true
  def handle_event("resend", _params, socket) do
    # To avoid sending many emails if a user decides to smash the resend button,
    # we only allow emails to be sent once every 30 seconds
    if throttle_socket?(socket) do
      {:noreply, socket}
    else
      Accounts.deliver_user_confirmation_instructions(
        socket.assigns.current_user,
        &url(~p"/users/confirm/#{&1}")
      )

      {:noreply,
       socket
       |> put_flash(:info, "The email has been sent to your inbox")
       |> assign(:last_sent, DateTime.utc_now())}
    end
  end

  defp throttle_socket?(socket) do
    not is_nil(socket.assigns.last_sent) and
      DateTime.diff(DateTime.utc_now(), socket.assigns.last_sent) < @delay_between_emails
  end
end
