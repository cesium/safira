defmodule SafiraWeb.UserConfirmationInstructionsLive do
  use SafiraWeb, :auth_view

  alias Safira.Accounts

  import SafiraWeb.UserAuth.Components.AuthPanel

  def render(assigns) do
    ~H"""
    <.auth_panel
      title={gettext("No confirmation instructions received?")}
      back={~p"/users/log_in"}
    >
      <:description>
        {gettext(
          "Didn't get the email to confirm your account? Enter the email you signed up with and we'll send you a new confirmation link."
        )}
      </:description>

      <.auth_form for={@form} id="resend_confirmation_form" phx-submit="send_instructions">
        <.auth_input
          field={@form[:email]}
          type="email"
          label={gettext("Email")}
          autocomplete="email"
          required
        />

        <:actions>
          <.auth_button
            title={gettext("Resend confirmation instructions")}
            phx-disable-with={gettext("Sending...")}
          />
        </:actions>
      </.auth_form>
    </.auth_panel>
    """
  end

  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       form: to_form(%{}, as: "user"),
       page_title: gettext("Verify your email")
     )}
  end

  def handle_event("send_instructions", %{"user" => %{"email" => email}}, socket) do
    if user = Accounts.get_user_by_email(email) do
      Accounts.deliver_user_confirmation_instructions(
        user,
        &url(~p"/users/confirm/#{&1}")
      )
    end

    info =
      "If your email is in our system and it has not been confirmed yet, you will receive an email with instructions shortly."

    {:noreply,
     socket
     |> put_flash(:info, info)
     |> redirect(to: ~p"/")}
  end
end
