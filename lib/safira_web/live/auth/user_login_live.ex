defmodule SafiraWeb.UserLoginLive do
  use SafiraWeb, :auth_view

  alias Safira.Event

  import SafiraWeb.UserAuth.Components.AuthPanel

  def render(assigns) do
    ~H"""
    <div class={["grid gap-3", @registrations_open && "md:grid-cols-2"]}>
      <.auth_panel title={gettext("Already with us?")}>
        <:description>
          {gettext(
            "If you already have an account, log in to access your personal area and all the good things inside."
          )}
        </:description>

        <.auth_form
          for={@form}
          id="login_form"
          action={
            ~p"/users/log_in?action=#{@action || ""}&action_id=#{@action_id || ""}&return_to=#{@return_to || ""}"
          }
          phx-update="ignore"
        >
          <.auth_input field={@form[:email]} type="email" label={gettext("Email")} required />
          <.auth_input
            field={@form[:password]}
            type="password"
            label={gettext("Password")}
            required
          />
          <div class="pt-3">
            <.auth_checkbox field={@form[:remember_me]}>
              {gettext("Keep me logged in")}
            </.auth_checkbox>
          </div>

          <:actions>
            <.auth_button title={gettext("Log in")} />
            <.auth_button
              title={gettext("Forgot my password")}
              variant="softer"
              navigate={~p"/users/reset_password"}
            />
          </:actions>
        </.auth_form>
      </.auth_panel>

      <.auth_panel :if={@registrations_open} title={gettext("Not yet with us?")}>
        <:description>
          {gettext(
            "Signing up and participating in SEI is free, and there's really nothing to lose. Get onboard!"
          )}
        </:description>

        <:actions>
          <.auth_button
            title={gettext("Sign up")}
            navigate={~p"/users/register"}
          />
        </:actions>
      </.auth_panel>
    </div>
    """
  end

  def mount(params, _session, socket) do
    email = Phoenix.Flash.get(socket.assigns.flash, :email)
    form = to_form(%{"email" => email}, as: "user")
    registrations_open = Event.registrations_open?()

    {:ok,
     assign(socket, form: form)
     |> assign(:current_page, :login)
     |> assign(registrations_open: registrations_open)
     |> assign(:page_title, login_title(registrations_open))
     |> assign(:action_id, Map.get(params, "action_id"))
     |> assign(:action, Map.get(params, "action"))
     |> assign(:return_to, Map.get(params, "return_to")), temporary_assigns: [form: form]}
  end

  defp login_title(true), do: gettext("Log in or sign up")
  defp login_title(false), do: gettext("Log in")
end
