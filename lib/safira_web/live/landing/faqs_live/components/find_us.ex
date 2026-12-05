defmodule SafiraWeb.Landing.FAQLive.Components.FindUs do
  @moduledoc false
  use SafiraWeb, :component
  import SafiraWeb.Components.Button

  @email "geral@seium.org"
  @tel "+351 253 604 448"
  @instagram "@sei.uminho"
  @linkedin "https://linkedin.com/company/sei-cesium"
  @discord "https://discord.gg/stUtCjsnHx"

  attr :class, :any, default: nil

  def find_us(assigns) do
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
        <ul class="flex flex-col gap-3 font-mono sm:gap-4">
          <li>
            <div class="grid grid-cols-12 gap-x-3">
              <.link
                href={"tel:#{tel()}"}
                class="col-span-12 grid grid-cols-subgrid items-center py-2 text-sm leading-relaxed sm:text-base lg:text-lg"
              >
                <.icon name="hero-phone" class="col-span-1 size-6 sm:size-7" />
                <span class="col-span-11 font-pixel">
                  Phone: <span class="underline text-accent">{tel()}</span>
                </span>
              </.link>
              <p class="col-start-2 col-span-11 font-pixel-grid">
                {gettext(
                  "You will be helped from CeSIUM's headquarters. We recommend calling between 11 AM and 7 PM."
                )}
              </p>
            </div>
          </li>
          <li>
            <div class="grid grid-cols-12 gap-x-3">
              <.link
                href={"mailto:#{email()}"}
                class="col-span-12 grid grid-cols-subgrid items-center py-2 text-sm leading-relaxed sm:text-base lg:text-lg"
              >
                <.icon name="hero-envelope" class="col-span-1 size-6 sm:size-7" />
                <span class="col-span-11 font-pixel">
                  E-mail: <span class="underline text-accent">{email()}</span>
                </span>
              </.link>
              <p class="col-start-2 col-span-11 font-pixel-grid">
                {gettext("You will be helped by our team. Expect a response within 24 hours.")}
              </p>
            </div>
          </li>
          <li>
            <.link
              href="https://instagram.com/sei.uminho"
              target="_blank"
              rel="noopener noreferrer"
              class="flex items-center gap-3 py-2 text-sm leading-relaxed sm:text-base lg:text-lg"
            >
              <.icon name="fa-brand-instagram" class="size-6 sm:size-7" />
              <span class="font-pixel">
                Instagram: <span class="underline text-accent">{instagram()}</span>
              </span>
            </.link>
          </li>
          <li>
            <.link
              href={linkedin()}
              target="_blank"
              rel="noopener noreferrer"
              class="flex items-center gap-3 py-2 text-sm leading-relaxed sm:text-base lg:text-lg"
            >
              <.icon name="fa-brand-linkedin-in" class="size-6 sm:size-7" />
              <span class="font-pixel">
                LinkedIn: <span class="underline text-accent">Open page</span>
              </span>
            </.link>
          </li>
          <li>
            <.link
              href={discord()}
              target="_blank"
              rel="noopener noreferrer"
              class="flex items-center gap-3 py-2 text-sm leading-relaxed sm:text-base lg:text-lg"
            >
              <.icon name="fa-brand-discord" class="size-6 sm:size-7" />
              <span class="font-pixel">
                Discord: <span class="underline text-accent">Join server</span>
              </span>
            </.link>
          </li>
        </ul>
      </div>
    </section>
    """
  end

  defp email do
    @email
  end

  defp tel do
    @tel
  end

  defp instagram do
    @instagram
  end

  defp linkedin do
    @linkedin
  end

  defp discord do
    @discord
  end
end
