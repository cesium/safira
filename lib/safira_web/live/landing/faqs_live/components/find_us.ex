defmodule SafiraWeb.Landing.FAQLive.Components.FindUs do
  @moduledoc false
  use SafiraWeb, :component
  import SafiraWeb.Components.Button

  attr :class, :any, default: nil

  def find_us(assigns) do
    assigns =
      assign(assigns, :contacts, [
        %{
          href: "tel:+351 253 604 448",
          icon: "hero-phone",
          label: "Phone:",
          value: "+351 253 604 448",
          description:
            gettext(
              "You will be helped from CeSIUM's headquarters. We recommend calling between 11 AM and 7 PM."
            )
        },
        %{
          href: "mailto:geral@seium.org",
          icon: "hero-envelope",
          label: "E-mail:",
          value: "geral@seium.org",
          description:
            gettext("You will be helped by our team. Expect a response within 24 hours.")
        },
        %{
          href: "https://instagram.com/sei.uminho",
          icon: "fa-brand-instagram",
          label: "Instagram:",
          value: "@sei.uminho",
          target: "_blank"
        },
        %{
          href: "https://linkedin.com/company/sei-cesium",
          icon: "fa-brand-linkedin-in",
          label: "LinkedIn:",
          value: "Open page",
          target: "_blank"
        },
        %{
          href: "https://discord.gg/stUtCjsnHx",
          icon: "fa-brand-discord",
          label: "Discord:",
          value: "Join server",
          target: "_blank"
        }
      ])

    ~H"""
    <section class={[
      @class,
      "grid grid-cols-1 text-white gap-5 lg:grid-cols-[4fr_6fr] lg:items-center"
    ]}>
      <div class="relative select-none lg:w-4/5">
        <img
          class="block h-auto w-full"
          src={~p"/images/map/find-us-map.webp"}
          alt="SEI location"
        />
        <img
          class="absolute left-1/2 top-1/2 size-10 -translate-x-1/2 -translate-y-1/2 animate-bounce sm:size-12 md:size-14 lg:size-16"
          src={~p"/images/map/map-pin.svg"}
          alt=""
          aria-hidden="true"
        />
        <div class="absolute bottom-3 left-3 flex flex-col gap-2 sm:bottom-4 sm:left-4">
          <p class="font-pixel-grid text-xs leading-relaxed text-white sm:text-sm">
            {gettext("Pedagogic Complex 2, Gualtar Campus, University of Minho")}
          </p>
          <.action_button
            href="https://maps.app.goo.gl/Wfk57Nmdbcvr2kZ77"
            target="_blank"
            rel="noopener noreferrer"
            title={gettext("Get Directions")}
            icon="hero-arrow-up-right"
            icon_pos="right"
            variant="softer"
            class="m-0! self-start! px-3! py-1.5! text-xs! sm:text-sm!"
            title_class="text-xs sm:text-sm"
          />
        </div>
      </div>
      <div class="self-start lg:self-center">
        <ul class="grid grid-cols-[auto_auto_1fr] gap-y-3 font-mono sm:gap-y-4">
          <li :for={contact <- @contacts} class="col-span-3 grid grid-cols-subgrid">
            <.link
              href={contact.href}
              target={Map.get(contact, :target)}
              rel={if Map.get(contact, :target), do: "noopener noreferrer", else: nil}
              class="col-span-3 grid grid-cols-subgrid items-center py-2 text-sm leading-relaxed sm:text-base lg:text-lg"
            >
              <.icon name={contact.icon} class="size-6 sm:size-7" />
              <span class="w-5" aria-hidden="true"></span>
              <span class="font-pixel">
                {contact.label} <span class="underline text-accent">{contact.value}</span>
              </span>
            </.link>
            <p :if={contact[:description]} class="col-start-3 font-pixel-grid">
              {contact.description}
            </p>
          </li>
        </ul>
      </div>
    </section>
    """
  end
end
