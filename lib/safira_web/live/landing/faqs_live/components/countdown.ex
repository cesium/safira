defmodule SafiraWeb.Landing.FAQLive.Components.Countdown do
  @moduledoc false
  use SafiraWeb, :component

  attr :class, :any, default: nil
  attr :target_datetime, :any, required: true

  def countdown(%{target_datetime: target} = assigns) do
    target_datetime = normalize_to_datetime!(target)
    seconds_left = max(DateTime.diff(target_datetime, DateTime.utc_now(), :second), 0)
    target_timestamp = DateTime.to_iso8601(target_datetime)

    assigns =
      assigns
      |> assign(:target_timestamp, target_timestamp)
      |> assign(:days_left, div(seconds_left, 86_400) |> pad_value())
      |> assign(:hours_left, div(rem(seconds_left, 86_400), 3_600) |> pad_value())
      |> assign(:minutes_left, div(rem(seconds_left, 3_600), 60) |> pad_value())
      |> assign(:seconds_left, rem(seconds_left, 60) |> pad_value())

    ~H"""
    <div
      id="event-countdown"
      phx-hook="EventCountdown"
      data-target={@target_timestamp}
      class={[@class, "countdown-border w-fit shrink-0 select-none"]}
    >
      <div class="px-2 py-4 sm:px-6 sm:py-5">
        <div class="flex items-start gap-2 sm:gap-3">
          <.section label={gettext("days")} unit="days" value={@days_left} />
          <span class="pt-0.5 font-pixel-grid text-2xl leading-none sm:text-4xl">:</span>
          <.section label={gettext("hours")} unit="hours" value={@hours_left} />
          <span class="pt-0.5 font-pixel-grid text-2xl leading-none sm:text-4xl">:</span>
          <.section label={gettext("minutes")} unit="minutes" value={@minutes_left} />
          <span class="pt-0.5 font-pixel-grid text-2xl leading-none sm:text-4xl">:</span>
          <.section label={gettext("seconds")} unit="seconds" value={@seconds_left} />
        </div>
      </div>
    </div>
    """
  end

  attr :label, :string, required: true
  attr :unit, :string, required: true
  attr :value, :string, required: true

  defp section(assigns) do
    ~H"""
    <div class="flex flex-col items-center">
      <p id={"countdown-#{@unit}"} class="font-pixel-grid text-3xl leading-none sm:text-5xl">
        {@value}
      </p>
      <p class="mt-2 font-pixel text-xs opacity-45 sm:text-base md:text-lg">{@label}</p>
    </div>
    """
  end

  defp pad_value(value) do
    value
    |> Integer.to_string()
    |> String.pad_leading(2, "0")
  end

  defp normalize_to_datetime!(%DateTime{} = dt), do: dt

  defp normalize_to_datetime!(%NaiveDateTime{} = ndt) do
    DateTime.from_naive!(ndt, "Etc/UTC")
  end

  defp normalize_to_datetime!(%Date{} = date) do
    date
    |> NaiveDateTime.new!(~T[00:00:00])
    |> DateTime.from_naive!("Etc/UTC")
  end
end
