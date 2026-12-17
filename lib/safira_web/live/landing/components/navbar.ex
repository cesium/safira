defmodule SafiraWeb.Landing.Components.Navbar do
  @moduledoc false
  use SafiraWeb, :component

  import SafiraWeb.Components.{Avatar, Dropdown, Button}

  attr :pages, :list, default: []
  attr :registrations_open?, :boolean, default: false
  attr :current_user, :map, default: nil
  attr :current_page, :atom, default: nil
  attr :class, :any, default: nil

  def navbar(assigns) do
    ~H"""
    <div class={@class}>
      <nav class="flex items-center justify-between py-10 px-10 md:px-15 box-content">
        <.link href="/" class="select-none">
          <img src="/images/sei-logo.svg" alt="SEI Logo" class="h-8 w-auto" />
        </.link>
        <div class="hidden lg:flex items-center gap-8.75 select-none">
          <.link :if={!@current_user} href="/" class="select-none">
            <img src="/images/cesium-logo.svg" alt="CeSIUM Logo" class="h-8 w-auto" />
          </.link>
          <.dropdown
            :if={@current_user}
            menu_items_wrapper_class="rounded-none bg-primary border-2 border-white/20 shadow-none ring-0"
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
                class="rounded-full border-2 border-white/20 transition-colors duration-300 hover:border-accent"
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
      </nav>
      <nav
        :if={@pages != [] && @current_page not in [:login, :register]}
        class="fixed inset-x-0 bottom-0 z-30 flex flex-col items-center gap-3 lg:grid lg:grid-cols-[1fr_auto_1fr] lg:items-end px-10 md:px-15 pt-12.5 pb-12.5 bg-radial-[100%_100%_at_bottom] from-black/80 to-transparent select-none pointer-events-none"
      >
        <div
          aria-hidden="true"
          class="absolute inset-0 -z-10 backdrop-blur-xs mask-t-from-50%"
        >
        </div>

        <div class="lg:justify-self-start shrink-0">
          <.link
            :if={@current_page != :home}
            navigate={~p"/"}
            class="pointer-events-auto flex items-center gap-2 font-pixel text-base text-white opacity-80 transition-colors duration-75 ease-in hover:text-accent"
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
            class="pointer-events-auto flex items-center gap-2 font-pixel text-base text-white opacity-80 transition-colors duration-75 ease-in hover:text-accent"
          >
            Scroll to discover more <.icon name="hero-arrow-down-mini" class="size-4" />
          </.link>
        </div>

        <div class="hidden lg:flex relative z-10 justify-self-center items-center gap-8.75">
          <.link
            :for={page <- @pages}
            navigate={page.url}
            aria-current={page.key == @current_page && "page"}
            class={[
              "pointer-events-auto font-pixel text-base text-white transition-colors duration-75 ease-in",
              if(page.key == @current_page,
                do:
                  "relative after:absolute after:inset-x-0 after:-bottom-2 after:h-1 after:rounded-full after:bg-white/60 after:blur-sm",
                else: "opacity-70 hover:text-accent"
              )
            ]}
          >
            {page.title}
            <.icon
              :if={page.key == @current_page}
              name="fa-circle-solid"
              class="absolute -bottom-2.5 left-1/2 size-1.5 -translate-x-1/2"
            />
          </.link>
        </div>

        <div class="hidden lg:block lg:justify-self-end shrink-0">
          <div :if={!@current_user} class="pointer-events-auto">
            <.action_button
              navigate={~p"/users/log_in"}
              title={gettext("Log in or sign up")}
              title_class="!text-sm leading-none"
              class="w-fit m-0 px-3! py-2! gap-1.5 border"
            />
          </div>
        </div>

        <div
          class="pointer-events-auto flex items-center gap-2 font-pixel font-medium text-base text-white cursor-pointer hover:text-accent lg:hidden"
          phx-click={show_mobile_navbar()}
        >
          <.icon name="hero-bars-3" /> Menu
        </div>
      </nav>
      <div
        id="mobile-navbar"
        class="bg-black/70 backdrop-blur-sm w-full h-dvh overflow-y-auto fixed inset-0 z-40 flex flex-col"
        style="display: none;"
      >
        <div class="flex gap-10 justify-center pt-15 pb-5">
          <img src="/images/sei-logo.svg" alt="SEI Logo" class="h-10 w-auto" />
          <img src="/images/cesium-logo.svg" alt="CeSIUM Logo" class="h-10 w-auto" />
        </div>
        <div class="w-full flex flex-col px-10 py-12 gap-7">
          <.link
            navigate={~p"/"}
            phx-click={hide_mobile_navbar()}
            class="font-pixel uppercase text-3xl text-white/60 transition-colors duration-75 ease-in hover:text-accent"
          >
            <.icon name="hero-arrow-left" /> Home
          </.link>
          <%= for page <- @pages do %>
            <.link
              navigate={page.url}
              phx-click={hide_mobile_navbar()}
              class="font-pixel uppercase text-3xl text-white/60 transition-colors duration-75 ease-in hover:text-accent"
            >
              {page.title}
            </.link>
          <% end %>
          <.link
            :if={user_type?(@current_user, :staff)}
            patch={~p"/dashboard/scanner"}
            phx-click={hide_mobile_navbar()}
            class="font-pixel uppercase text-3xl text-white/60 transition-colors duration-75 ease-in hover:text-accent"
          >
            Dashboard
          </.link>
          <.link
            :if={user_type?(@current_user, :attendee)}
            patch={~p"/app"}
            phx-click={hide_mobile_navbar()}
            class="font-pixel uppercase text-3xl text-white/60 transition-colors duration-75 ease-in hover:text-accent"
          >
            App
          </.link>
          <.link
            :if={user_type?(@current_user, :company)}
            patch={~p"/sponsor/scanner"}
            phx-click={hide_mobile_navbar()}
            class="font-pixel uppercase text-3xl text-white/60 transition-colors duration-75 ease-in hover:text-accent"
          >
            Scanner
          </.link>
          <.action_button
            :if={@current_user}
            method="delete"
            href={~p"/users/log_out"}
            title={gettext("Sign out")}
            title_class="!text-xl !text-white/80 leading-none"
            class="w-fit m-0! px-3! py-2! gap-1.5 border"
          />
          <.action_button
            :if={!@current_user}
            navigate={~p"/users/log_in"}
            title={gettext("Log in or sign up")}
            title_class="!text-xl !text-white/80 leading-none"
            class="w-fit m-0! px-3! py-2! gap-1.5 border"
          />
        </div>
        <div
          class="w-full p-8 flex items-center justify-center gap-2 font-pixel font-medium text-base cursor-pointer hover:text-accent"
          phx-click={hide_mobile_navbar()}
        >
          <.icon name="hero-x-mark" /> Close
        </div>
      </div>
    </div>
    """
  end

  def show_mobile_navbar(js \\ %JS{}) do
    js
    |> JS.add_class("overflow-hidden", to: "body")
    |> JS.show(to: "#mobile-navbar-container", transition: "fade-in")
    |> JS.show(
      to: "#mobile-navbar",
      display: "flex",
      time: 300,
      transition:
        {"transition ease-in-out duration-300 transform", "-translate-x-full", "translate-x-0"}
    )
    |> JS.add_class("overflow-hidden", to: "body")
    |> JS.hide(to: "#show-mobile-navbar", transition: "fade-out")
    |> JS.dispatch("js:call", to: "#hide-mobile-navbar", detail: %{call: "focus", args: []})
  end

  def hide_mobile_navbar(js \\ %JS{}) do
    js
    |> JS.remove_class("overflow-hidden", to: "body")
    |> JS.hide(to: "#mobile-navbar-container", transition: "fade-out")
    |> JS.hide(
      to: "#mobile-navbar",
      time: 300,
      transition:
        {"transition ease-in-out duration-300 transform", "translate-x-0", "-translate-x-full"}
    )
    |> JS.remove_class("overflow-hidden", to: "body")
    |> JS.show(to: "#show-mobile-navbar", transition: "fade-in")
    |> JS.dispatch("js:call", to: "#show-mobile-navbar", detail: %{call: "focus", args: []})
  end

  defp user_type?(user, type) do
    user && user.type == type
  end
end
