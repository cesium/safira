defmodule SafiraWeb.Landing.Components.Navbar do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.{Avatar, Dropdown, Button}

  attr :pages, :list, default: []
  attr :registrations_open?, :boolean, default: false
  attr :login_enabled?, :boolean, default: false
  attr :current_user, :map, default: nil
  attr :current_page, :atom, default: nil
  attr :class, :any, default: nil

  def navbar(assigns) do
    assigns =
      assign(
        assigns,
        :mobile_links,
        mobile_links(assigns.pages, assigns.current_page, assigns.current_user)
      )

    ~H"""
    <div id="landing-navbar" class={["group", @class]}>
      <nav class="flex items-center justify-between pt-16 pb-10 lg:pt-10 px-6.5 md:px-15 box-content">
        <.link navigate="/" class="select-none">
          <img src={~p"/images/sei-logo.svg"} alt="SEI Logo" class="h-8 w-auto" />
        </.link>
        <.link
          href="https://cesium.di.uminho.pt/pt"
          target="_blank"
          class="hidden lg:block select-none"
        >
          <img src={~p"/images/cesium-logo.svg"} alt="CeSIUM Logo" class="h-8 w-auto" />
        </.link>
      </nav>
      <div
        id="mobile-navbar"
        phx-window-keydown={close_mobile_navbar()}
        phx-key="Escape"
        class="lg:hidden fixed inset-0 z-40 flex flex-col overflow-y-auto overscroll-contain bg-black/70 backdrop-blur-sm pb-24 invisible opacity-0 transition-all duration-300 ease-out group-data-menu-open:visible group-data-menu-open:opacity-100"
      >
        <div class="flex gap-10 justify-center pt-16">
          <img src={~p"/images/sei-logo.svg"} alt="SEI Logo" class="h-8 w-auto" />
          <.link href="https://cesium.di.uminho.pt/pt" target="_blank">
            <img src={~p"/images/cesium-logo.svg"} alt="CeSIUM Logo" class="h-8 w-auto" />
          </.link>
        </div>
        <div class="flex flex-col px-6.5 pt-16 gap-3">
          <.mobile_item :for={{link, index} <- Enum.with_index(@mobile_links)} index={index}>
            <.link
              navigate={link.url}
              phx-click={close_mobile_navbar()}
              aria-current={link.key == @current_page && "page"}
              class={[
                "flex w-fit items-center gap-3 font-pixel text-3xl transition-colors duration-75 ease-in",
                if(link.key == @current_page,
                  do: "text-white",
                  else: "text-white/60 hover:text-accent"
                )
              ]}
            >
              <.icon :if={link.key == :home} name="hero-arrow-left" />
              <span
                :if={link.key == @current_page}
                class="relative flex before:absolute before:-inset-x-3 before:-inset-y-2 before:rounded-full before:bg-white/40 before:blur-md"
              >
                <.icon name="fa-circle-solid" class="relative size-1.5" />
              </span>
              {link.title}
            </.link>
          </.mobile_item>
          <.mobile_item index={length(@mobile_links)}>
            <.action_button
              :if={@current_user}
              method="delete"
              href={~p"/users/log_out"}
              title={gettext("Sign out")}
              title_class="text-white/80 leading-none"
              class="w-fit m-0! mt-3!"
            />
            <.action_button
              :if={!@current_user && @login_enabled?}
              navigate={~p"/users/log_in"}
              phx-click={close_mobile_navbar()}
              title={login_title(@registrations_open?)}
              title_class="text-white/80 leading-none"
              class="w-fit m-0! mt-3!"
            />
          </.mobile_item>
        </div>
      </div>
      <nav
        :if={@current_page not in [:login, :register]}
        class="fixed inset-x-0 bottom-0 z-40 flex flex-col items-center gap-3 lg:grid lg:grid-cols-[1fr_auto_1fr] px-6.5 md:px-15 pt-12.5 pb-13 lg:pb-12.5 bg-linear-to-t from-black via-black/80 to-transparent lg:bg-radial-[100%_100%_at_bottom] lg:from-black/80 lg:via-none transition duration-300 max-lg:group-data-menu-open:from-transparent max-lg:group-data-menu-open:via-transparent select-none pointer-events-none"
      >
        <div
          aria-hidden="true"
          class="absolute inset-x-0 bottom-0 -top-16 lg:top-0 -z-10 backdrop-blur-xs mask-t-from-50% transition-opacity duration-300 max-lg:group-data-menu-open:opacity-0"
        >
        </div>

        <.link
          :if={@current_page != :home}
          navigate={~p"/"}
          class="pointer-events-auto hidden lg:flex lg:col-start-1 lg:justify-self-start items-center gap-2 font-pixel text-base text-white opacity-80 transition duration-300 ease-out hover:text-accent"
        >
          <.icon name="hero-arrow-left-mini" class="size-4" /> Back to homepage
        </.link>

        <.link
          :if={@current_page == :home}
          id="hero-scroll-link"
          href="#about"
          phx-hook="HeroScrollLink"
          data-hidden
          inert
          phx-mounted={JS.ignore_attributes(["data-hidden", "inert"])}
          class="pointer-events-auto lg:col-start-1 lg:justify-self-start flex items-center gap-2 whitespace-nowrap font-pixel text-base text-white opacity-80 transition duration-500 ease-in-out hover:text-accent max-lg:data-hidden:-translate-y-full lg:data-hidden:-translate-x-full data-hidden:opacity-0 max-lg:group-data-menu-open:invisible max-lg:group-data-menu-open:opacity-0"
        >
          Scroll to discover more <.icon name="hero-arrow-down-mini" class="size-4" />
        </.link>

        <div class="hidden lg:flex lg:col-start-2 gap-8.75">
          <.link
            :for={page <- @pages}
            navigate={page.url}
            aria-current={page.key == @current_page && "page"}
            class={[
              "pointer-events-auto font-pixel text-base text-white transition-colors duration-75 ease-in",
              if(page.key == @current_page,
                do:
                  "relative after:absolute after:top-full after:left-1/2 after:-z-10 after:-mt-2.5 after:h-5 after:w-20 after:-translate-x-1/2 after:bg-radial after:from-white/20 after:to-transparent after:to-70%",
                else: "opacity-70 hover:text-accent"
              )
            ]}
          >
            {page.title}
            <.icon
              :if={page.key == @current_page}
              name="fa-circle-solid"
              class="absolute -bottom-2.5 left-1/2 size-1 -translate-x-1/2"
            />
          </.link>
        </div>

        <div class="hidden lg:block lg:col-start-3 lg:justify-self-end pointer-events-auto">
          <.action_button
            :if={!@current_user && @login_enabled?}
            navigate={~p"/users/log_in"}
            title={login_title(@registrations_open?)}
            title_class="leading-none"
          />
          <.dropdown
            :if={@current_user}
            menu_items_wrapper_class="bottom-full mb-2 origin-bottom-right rounded-none bg-primary border-2 border-white/20 shadow-none ring-0"
          >
            <:trigger_element>
              <.avatar
                name={@current_user.name}
                src={
                  Uploaders.UserPicture.url(
                    {@current_user.picture, @current_user},
                    :original,
                    signed: true
                  )
                }
                size={:sm}
                class="rounded-full border-2 border-white/20 transition-colors duration-300 hover:border-accent cursor-pointer"
              />
            </:trigger_element>
            <.dropdown_menu_item
              :if={user_type?(@current_user, :staff)}
              class="font-pixel uppercase text-white bg-transparent hover:bg-accent/10 hover:text-accent"
              link_type="a"
              to="/dashboard/scanner"
              label="Dashboard"
            />
            <.dropdown_menu_item
              :if={user_type?(@current_user, :attendee)}
              class="font-pixel uppercase text-white bg-transparent hover:bg-accent/10 hover:text-accent"
              link_type="a"
              to={
                if @current_user.confirmed_at,
                  do: "/app",
                  else: "/users/confirmation_pending"
              }
              label="App"
            />
            <.dropdown_menu_item
              :if={user_type?(@current_user, :company)}
              class="font-pixel uppercase text-white bg-transparent hover:bg-accent/10 hover:text-accent"
              link_type="a"
              to="/sponsor/scanner"
              label="Scanner"
            />
            <.dropdown_menu_item
              class="font-pixel uppercase text-white bg-transparent hover:bg-accent/10 hover:text-accent"
              link_type="a"
              method="delete"
              to="/users/log_out"
              label="Sign Out"
            />
          </.dropdown>
        </div>

        <button
          id="mobile-navbar-toggle"
          type="button"
          phx-click={toggle_mobile_navbar()}
          aria-label="Menu"
          aria-controls="mobile-navbar"
          aria-expanded="false"
          class="lg:hidden pointer-events-auto relative flex items-center gap-2 font-pixel font-medium text-base text-white cursor-pointer transition-colors duration-300 hover:text-accent after:absolute after:inset-x-0 after:-bottom-2 after:h-1 after:rounded-full after:bg-white/60 after:blur-sm"
        >
          <span aria-hidden="true" class="relative h-3 w-4.5">
            <span class="absolute inset-x-0 top-0 h-0.5 bg-current transition duration-300 ease-out group-data-menu-open:translate-y-1.25 group-data-menu-open:rotate-45" />
            <span class="absolute inset-x-0 top-1.25 h-0.5 bg-current transition duration-300 ease-out group-data-menu-open:scale-x-0" />
            <span class="absolute inset-x-0 bottom-0 h-0.5 bg-current transition duration-300 ease-out group-data-menu-open:-translate-y-1.25 group-data-menu-open:-rotate-45" />
          </span>
          <span aria-hidden="true" class="grid overflow-hidden text-left">
            <span class="col-start-1 row-start-1 transition duration-300 ease-out group-data-menu-open:-translate-y-full">
              Menu
            </span>
            <span class="col-start-1 row-start-1 translate-y-full transition duration-300 ease-out group-data-menu-open:translate-y-0">
              Close
            </span>
          </span>
        </button>
      </nav>
    </div>
    """
  end

  attr :index, :integer, required: true
  slot :inner_block, required: true

  defp mobile_item(assigns) do
    ~H"""
    <div
      class="translate-y-8 opacity-0 transition duration-500 ease-out group-data-menu-open:translate-y-0 group-data-menu-open:opacity-100 motion-reduce:transition-none"
      style={"transition-delay: #{@index * 50}ms"}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  defp toggle_mobile_navbar do
    JS.toggle_attribute({"data-menu-open", "true"}, to: "#landing-navbar")
    |> JS.toggle_attribute({"aria-expanded", "true", "false"}, to: "#mobile-navbar-toggle")
  end

  defp close_mobile_navbar do
    JS.remove_attribute("data-menu-open", to: "#landing-navbar")
    |> JS.set_attribute({"aria-expanded", "false"}, to: "#mobile-navbar-toggle")
  end

  defp mobile_links(pages, current_page, user) do
    home = if current_page == :home, do: [], else: [%{key: :home, title: "Home", url: ~p"/"}]
    home ++ pages ++ user_links(user)
  end

  defp user_links(%{type: :staff}),
    do: [%{key: :dashboard, title: "Dashboard", url: ~p"/dashboard/scanner"}]

  defp user_links(%{type: :attendee, confirmed_at: confirmed_at}) do
    url = if confirmed_at, do: ~p"/app", else: ~p"/users/confirmation_pending"

    [%{key: :app, title: "App", url: url}]
  end

  defp user_links(%{type: :company}),
    do: [%{key: :scanner, title: "Scanner", url: ~p"/sponsor/scanner"}]

  defp user_links(_), do: []

  defp login_title(true), do: gettext("Log in or sign up")
  defp login_title(false), do: gettext("Log in")

  defp user_type?(user, type) do
    user && user.type == type
  end
end
