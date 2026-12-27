defmodule SafiraWeb.Components.CVUpload do
  @moduledoc """
  Attendee Curriculum Vitae upload component.
  """
  use SafiraWeb, :live_component

  alias Safira.Accounts
  alias Safira.Uploaders.CV

  import SafiraWeb.Components.ImageUploader

  attr :class, :string, default: "mt-10", doc: "Classes for the form body."
  attr :uploader_radius, :string, default: "rounded-2xl", doc: "Corner radius of the drop zone."
  slot :submit, required: true

  @impl true
  def render(assigns) do
    ~H"""
    <div>
      <.simple_form
        for={@form}
        id="attendee-form"
        phx-target={@myself}
        phx-change="validate"
        phx-submit="save"
        class={@class}
      >
        <div class="flex flex-col md:flex-row w-full gap-4">
          <div class="w-full space-y-2">
            <.image_uploader
              radius={@uploader_radius}
              class="h-40 border-light/20! hover:border-accent/50! hover:shadow-[0_0_20px_2px] hover:shadow-accent/25 transition-all! duration-300! hover:bg-accent/10!"
              upload={@uploads.cv}
            >
              <:placeholder>
                <div class="select-none flex flex-col gap-2 items-center text-lightMuted dark:text-darkMuted">
                  <.icon name="hero-arrow-up-tray" class="w-12 h-12" />
                  <p class="px-4 text-center font-pixel">Upload your Curriculum Vitae</p>
                </div>
              </:placeholder>
            </.image_uploader>
            <div :if={@current_user.cv} class="pt-2">
              <p class="text-sm text-lightSahde dark:text-darkMuted">
                {gettext("Current CV: ")}<span class="text-lightMuted"><%= @current_user.cv.file_name %></span>
              </p>
              <p class="text-sm text-lightMuted dark:text-darkMuted">
                {gettext("You can replace your current CV by uploading a new one.")}
              </p>
            </div>
          </div>
        </div>
        <:actions>
          {render_slot(@submit)}
        </:actions>
      </.simple_form>
    </div>
    """
  end

  @impl true
  def mount(socket) do
    {:ok,
     socket
     |> assign(:uploaded_files, [])
     |> allow_upload(:cv,
       accept: CV.extension_whitelist(),
       max_entries: 1,
       max_file_size: 10_000_000
     )}
  end

  @impl true
  def update(%{current_user: user} = assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> assign_new(:form, fn ->
       to_form(Accounts.change_user_profile(user))
     end)}
  end

  @impl true
  def handle_event("validate", _params, socket) do
    {:noreply, socket}
  end

  def handle_event("save", %{}, socket) do
    save_user(socket, %{})
  end

  defp save_user(socket, user_params) do
    case Accounts.update_user(socket.assigns.current_user, user_params) do
      {:ok, user} ->
        case consume_pdf_data(user, socket) do
          {:ok, user} ->
            {:noreply,
             socket
             |> put_flash(:success, "CV uploaded successfully.")
             |> assign(current_user: Map.put(socket.assigns.current_user, :cv, user.cv))
             |> push_patch(to: socket.assigns.patch)}

          {:error, reason} ->
            {:noreply,
             socket |> put_flash(:error, reason) |> push_patch(to: socket.assigns.patch)}
        end

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp consume_pdf_data(user, socket) do
    consume_uploaded_entries(socket, :cv, fn %{path: path}, entry ->
      Accounts.update_user_cv(user, %{
        "cv" => %Plug.Upload{
          content_type: entry.client_type,
          filename: entry.client_name,
          path: path
        }
      })
      |> case do
        {:ok, user} ->
          {:ok, user}

        {:error, _changeset} ->
          {:error, "An error occurred while updating the user."}
      end
    end)
    |> case do
      [] ->
        {:error, "Select a file to upload."}

      [error: _message] ->
        {:error, "An error occurred while uploading the file."}

      [user] ->
        {:ok, user}
    end
  end
end
