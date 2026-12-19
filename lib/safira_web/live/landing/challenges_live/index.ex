defmodule SafiraWeb.Landing.ChallengesLive.Index do
  @moduledoc false

  use SafiraWeb, :landing_view
  import SafiraWeb.Components.Markdown

  on_mount {SafiraWeb.VerifyFeatureFlag, "challenges_enabled"}

  alias Safira.Challenges
  alias Safira.Uploaders.Prize, as: PrizeUploader
  alias SafiraWeb.Helpers

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, :current_page, :challenges)}
  end

  @impl true
  def handle_params(_params, _url, socket) do
    challenges = Challenges.list_challenges()

    {:noreply,
     socket
     |> assign(:challenges, challenges)
     |> assign(:selected_challenge, Enum.at(challenges, 0))}
  end

  @impl true
  def handle_event("challenge_change", %{"challenge_id" => challenge_id}, socket) do
    case Enum.find(socket.assigns.challenges, fn challenge -> challenge.id == challenge_id end) do
      nil -> {:noreply, socket}
      challenge -> {:noreply, assign(socket, :selected_challenge, challenge)}
    end
  end

  attr :prize, :map, required: true

  defp prize_card(assigns) do
    ~H"""
    <li class={[
      "grid min-h-24 items-center gap-3 p-3 text-light sm:grid-cols-3 sm:gap-4 sm:p-4",
      if(@prize.prize.image, do: "grid-cols-[minmax(0,1fr)_auto]", else: "grid-cols-1"),
      prize_background(@prize.place)
    ]}>
      <div class="flex min-w-0 flex-col gap-1 sm:contents">
        <span class={[
          "font-pixel-grid text-2xl leading-none sm:justify-self-center sm:text-8xl",
          @prize.place == 2 && "sm:order-last"
        ]}>
          {@prize.place}<sup class="text-sm sm:text-6xl">{Helpers.place_suffix(@prize.place)}</sup>
        </span>
        <p class="min-w-0 font-geist text-sm leading-5 wrap-break-word sm:text-center sm:text-base sm:leading-6">
          {@prize.prize.name}
        </p>
      </div>
      <div class={[
        !@prize.prize.image && "hidden sm:block",
        @prize.place == 2 && "sm:order-first"
      ]}>
        <img
          :if={@prize.prize.image}
          src={PrizeUploader.url({@prize.prize.image, @prize.prize}, :original, signed: true)}
          alt=""
          class="mx-auto size-18 max-w-full object-contain sm:size-36"
        />
      </div>
    </li>
    """
  end

  defp prize_background(1), do: "bg-linear-to-l from-gold-shade/60 to-black/60"
  defp prize_background(2), do: "bg-linear-to-l from-black/60 to-silver-dark/60"
  defp prize_background(3), do: "bg-linear-to-l from-bronze-shade/60 to-black/60"
  defp prize_background(_place), do: "bg-light/5"
end
