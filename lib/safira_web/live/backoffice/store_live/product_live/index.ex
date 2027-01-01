defmodule SafiraWeb.Backoffice.ProductLive.Index do
  use SafiraWeb, :backoffice_view

  alias Safira.Store
  alias Safira.Store.Product
  alias SafiraWeb.StaffRoles

  import SafiraWeb.Components.Table
  import SafiraWeb.Components.TableSearch

  on_mount {SafiraWeb.StaffRoles,
            index: %{"products" => ["show"]},
            new: %{"products" => ["edit"]},
            edit: %{"products" => ["edit"]},
            show: %{"products" => ["show"]}}

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_params(params, _url, socket) do
    case Store.list_products(params) do
      {:ok, {products, meta}} ->
        {:noreply,
         socket
         |> assign(:current_page, :store)
         |> assign(:meta, meta)
         |> assign(:params, params)
         |> stream(:products, products, reset: true)
         |> apply_action(socket.assigns.live_action, params)}

      {:error, _} ->
        {:noreply, socket}
    end
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Product")
    |> assign(:product, Store.get_product!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Product")
    |> assign(:product, %Product{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Products")
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    if StaffRoles.has_permission?(socket.assigns.current_user, %{"products" => ["delete"]}) do
      product = Store.get_product!(id)
      {:ok, _} = Store.delete_product(product)

      {:noreply, stream_delete(socket, :products, product)}
    else
      {:noreply,
       put_flash(socket, :error, gettext("You are not authorized to perform this action."))}
    end
  end
end
