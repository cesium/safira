defmodule SafiraWeb.Landing.FAQLive.Components.Countdown do
  @moduledoc false
  use SafiraWeb, :component

  attr :class, :any, default: nil
  attr :target_datetime, :any, required: true

  def countdown(%{target_datetime: target} = assigns) do
    now = DateTime.utc_now()
    target_dt = normalize_to_datetime!(target)

    seconds_left = max(DateTime.diff(target_dt, now, :second), 0)

    days_left = div(seconds_left, 24 * 60 * 60)
    hours_left = div(rem(seconds_left, 24 * 60 * 60), 60 * 60)
    minutes_left = div(rem(seconds_left, 60 * 60), 60)
    seconds_left = rem(seconds_left, 60)

    assigns =
      assigns
      |> assign(:days_left, pad_value(days_left))
      |> assign(:hours_left, pad_value(hours_left))
      |> assign(:minutes_left, pad_value(minutes_left))
      |> assign(:seconds_left, pad_value(seconds_left))

    ~H"""
    <div class={[@class, "w-fit shrink-0 bg-linear-to-r from-blue-landing via-accent to-blue-landing p-0.5 select-none"]}>
      <div class="bg-black px-2 py-4 sm:px-6 sm:py-5">
        <div class="flex items-start gap-2 sm:gap-3">
          <.section label={gettext("days")} value={@days_left} />
          <span class="pt-0.5 font-pixel-grid text-2xl leading-none sm:text-4xl">:</span>
          <.section label={gettext("hours")} value={@hours_left} />
          <span class="pt-0.5 font-pixel-grid text-2xl leading-none sm:text-4xl">:</span>
          <.section label={gettext("minutes")} value={@minutes_left} />
          <span class="pt-0.5 font-pixel-grid text-2xl leading-none sm:text-4xl">:</span>
          <.section label={gettext("seconds")} value={@seconds_left} />
        </div>
      </div>
    </div>
    """
  end

  attr :label, :string, required: true
  attr :value, :string, required: true

  defp section(assigns) do
    ~H"""
    <div class="flex flex-col items-center">
      <p class="font-pixel-grid text-3xl leading-none sm:text-5xl">{@value}</p>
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
