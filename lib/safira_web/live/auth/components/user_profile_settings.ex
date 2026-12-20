defmodule SafiraWeb.UserAuth.Components.UserProfileSettings do
  @moduledoc """
  Component responsible for the user profile settings (change name, handle, password, email, etc.)
  Can be used in the backoffice or in the app.

  Callers pass the submit button in a `:submit` slot.
  """

  use SafiraWeb, :live_component

  alias Safira.Accounts
  alias Safira.Uploaders.UserPicture

  import SafiraWeb.Components.Avatar
  import SafiraWeb.Components.Forms
  import SafiraWeb.Components.ImageUploader

  alias Safira.Accounts

  @impl true
  def mount(socket) do
    {:ok,
     socket
     |> allow_upload(:picture,
       accept: UserPicture.extension_whitelist(),
       max_entries: 1
     )}
  end

  @impl true
  def update(assigns, socket) do
    user = assigns.user

    profile_changeset = Accounts.change_user_profile(user)

    # The new_user_session_changeset is for the form that, on submit, creates a new user session after the password
    # update. A second form is needed because the user can change the email and password at the same time on the
    # main form, and so isn't possible use it to send the submit to create a new session token, since the email
    # isn't validated yet (need e-mail confirmation)
    new_user_session_changeset = Accounts.change_user_password(user)

    base_path = get_base_path_by_user_type(user)

    socket =
      socket
      |> assign(assigns)
      |> assign_new(:flash_variant, fn -> :default end)
      |> assign(:profile_form, to_form(profile_changeset))
      |> assign(new_user_session_form: to_form(new_user_session_changeset))
      |> assign(current_password: nil)
      |> assign(trigger_form_action: false)
      |> assign(base_path: base_path)
      |> assign(notification_text: nil)

    {:ok, socket}
  end

  @impl true
  def handle_event("validate_profile", params, socket) do
    %{"user" => user_params} = params
    %{"current_password" => current_password} = user_params
    user = socket.assigns.user

    changeset = Accounts.change_user_profile(user, user_params)

    # The new_user_session_changeset need to be updated with the new password,
    # but never with the new email (that will not be changed yet, on form submit)
    new_user_session_changeset =
      Accounts.change_user_password(user, %{
        email: user.email,
        password: Map.get(user_params, "password_confirmation", "")
      })

    {:noreply,
     socket
     |> assign(profile_form: to_form(changeset, action: :validate))
     |> assign(new_user_session_form: to_form(new_user_session_changeset))
     |> assign(current_password: current_password)}
  end

  def handle_event("update_profile", params, socket) do
    %{"user" => user_params} = params
    %{"current_password" => current_password} = user_params
    user = socket.assigns.user

    email_changed? = user.email != user_params["email"]

    password_changed? =
      user_params["password"] != nil && String.trim(user_params["password"]) != ""

    update_feedback = Accounts.update_user_profile(user, current_password, user_params)

    case update_feedback do
      {:ok, applied_user} ->
        case consume_picture_data(applied_user, socket) do
          {:ok, final_user} ->
            profile_changeset =
              final_user
              |> Accounts.change_user_profile()
              |> to_form()

            if email_changed? do
              Accounts.deliver_user_update_email_instructions(
                applied_user,
                user.email,
                &url(~p"/users/settings/confirm_email/#{&1}")
              )
            end

            info =
              "Profile updated successfully.
                #{if email_changed? do
                "A link to confirm your email change has been sent to the new address."
              else
                ""
              end}"

            send(self(), {:update_current_user, final_user})

            {:noreply,
             socket
             |> assign(profile_form: profile_changeset)
             |> assign(user: final_user)
             |> assign(current_user: final_user)
             |> assign(current_password: nil)
             |> assign(trigger_form_action: password_changed?)
             |> assign(notification_text: info)
             |> put_flash(:success, info)}
        end

      {:error, changeset} ->
        {:noreply,
         socket
         |> assign(profile_form: to_form(changeset))}
    end
  end

  defp consume_picture_data(user, socket) do
    consume_uploaded_entries(socket, :picture, fn %{path: path}, entry ->
      Accounts.update_user_picture(user, %{
        "picture" => %Plug.Upload{
          content_type: entry.client_type,
          filename: entry.client_name,
          path: path
        }
      })
    end)
    |> case do
      [updated_user] ->
        {:ok, updated_user}

      _errors ->
        {:ok, user}
    end
  end

  attr :icon, :string, required: true
  attr :title, :string, required: true

  defp settings_section(assigns) do
    ~H"""
    <div class="flex flex-row items-center pb-2 mb-4 h-12 border-b-2 border-current/10">
      <.icon name={@icon} class="size-4 text-accent" />
      <h2 class="font-pixel-grid font-semibold uppercase tracking-wider text-xs px-2 text-current/50">
        {@title}
      </h2>
    </div>
    """
  end

  attr :field, Phoenix.HTML.FormField, required: true
  attr :label, :string, required: true
  attr :type, :string, default: "text"
  attr :rest, :global, include: ~w(required value)

  defp settings_field(assigns) do
    ~H"""
    <.field
      field={@field}
      type={@type}
      label={@label}
      class="rounded-none border-2 border-current/20 bg-current/5 text-current focus:border-accent/60 focus:outline-none focus:ring-0"
      label_class="font-pixel-grid uppercase tracking-wider text-xs text-current/50"
      {@rest}
    />
    """
  end
end
