defmodule SafiraWeb.UserResetPasswordLive do
  use SafiraWeb, :auth_view

  alias Safira.Accounts

  import SafiraWeb.UserAuth.Components.AuthPanel

  def render(assigns) do
    ~H"""
    <.auth_panel title={gettext("Reset password")} back={~p"/users/log_in"}>
      <:description>
        {gettext(
          "Choose a new password for your account. It needs at least 12 characters, so go for something memorable but hard to guess."
        )}
      </:description>

      <.auth_form
        for={@form}
        id="reset_password_form"
        phx-submit="reset_password"
        phx-change="validate"
      >
        <.auth_input
          field={@form[:password]}
          type="password"
          label={gettext("New password")}
          autocomplete="new-password"
          required
        />
        <.auth_input
          field={@form[:password_confirmation]}
          type="password"
          label={gettext("Confirm new password")}
          autocomplete="new-password"
          required
        />

        <:actions>
          <.auth_button
            title={gettext("Reset password")}
            disabled={@form.errors != []}
          />
        </:actions>
      </.auth_form>
    </.auth_panel>
    """
  end

  def mount(params, _session, socket) do
    socket = assign_user_and_token(socket, params)

    form_source =
      case socket.assigns do
        %{user: user} ->
          Accounts.change_user_password(user)

        _ ->
          %{}
      end

    {:ok,
     socket
     |> assign(:page_title, gettext("Log in or sign up"))
     |> assign_form(form_source), temporary_assigns: [form: nil]}
  end

  # Do not log in the user after reset password to avoid a
  # leaked token giving the user access to the account.
  def handle_event("reset_password", %{"user" => user_params}, socket) do
    case Accounts.reset_user_password(socket.assigns.user, user_params) do
      {:ok, _} ->
        {:noreply,
         socket
         |> put_flash(:success, "Password reset successfully.")
         |> redirect(to: ~p"/users/log_in")}

      {:error, changeset} ->
        {:noreply, assign_form(socket, Map.put(changeset, :action, :insert))}
    end
  end

  def handle_event("validate", %{"user" => user_params}, socket) do
    changeset = Accounts.change_user_password(socket.assigns.user, user_params)
    {:noreply, assign_form(socket, Map.put(changeset, :action, :validate))}
  end

  defp assign_user_and_token(socket, %{"token" => token}) do
    if user = Accounts.get_user_by_reset_password_token(token) do
      assign(socket, user: user, token: token)
    else
      socket
      |> put_flash(:error, "Reset password link is invalid or it has expired.")
      |> redirect(to: ~p"/")
    end
  end

  defp assign_form(socket, %{} = source) do
    assign(socket, :form, to_form(source, as: "user"))
  end
end
