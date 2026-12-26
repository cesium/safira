defmodule SafiraWeb.UserForgotPasswordLive do
  use SafiraWeb, :auth_view

  alias Safira.Accounts

  import SafiraWeb.UserAuth.Components.AuthPanel

  def render(assigns) do
    ~H"""
    <.auth_panel title={gettext("Forgot your password?")} back={~p"/users/log_in"}>
      <:description>
        {gettext(
          "Happens to the best of us. Enter the email you signed up with and we'll send you a link to choose a new password."
        )}
      </:description>

      <.auth_form for={@form} id="reset_password_form" phx-submit="send_email">
        <.auth_input
          field={@form[:email]}
          type="email"
          label={gettext("Email")}
          autocomplete="email"
          required
        />

        <:actions>
          <.auth_button
            title={gettext("Send reset link")}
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
       page_title: gettext("Log in or sign up")
     )}
  end

  def handle_event("send_email", %{"user" => %{"email" => email}}, socket) do
    if user = Accounts.get_user_by_email(email) do
      Accounts.deliver_user_reset_password_instructions(
        user,
        &url(~p"/users/reset_password/#{&1}")
      )
    end

    info =
      "If your email is in our system, you will receive instructions to reset your password shortly."

    {:noreply,
     socket
     |> put_flash(:info, info)
     |> redirect(to: ~p"/")}
  end
end
