defmodule SafiraWeb.Landing.HomeLive.Components.InfoSection do
  @moduledoc """
  Info section component showcasing event activities in a bento grid layout.
  """
  use SafiraWeb, :component

  import SafiraWeb.Landing.Components.ActivityCard

  def info_section(assigns) do
    activity_card_groups = activity_card_groups()

    activity_dots =
      activity_card_groups
      |> Enum.flat_map(& &1.activities)
      |> Enum.reject(& &1.clone)

    assigns =
      assigns
      |> assign(:activity_card_groups, activity_card_groups)
      |> assign(:activity_dots, activity_dots)

    ~H"""
    <div class="flex flex-col items-center py-16 text-white">
      <div class="max-w-3xl text-center space-y-6 mb-16">
        <h2 class="font-pixel lg:text-3xl text-4xl md:text-5xl leading-tight">
          The Software Engineering Week is back, <br /> let's just
          <span class="underline underline-offset-8">SEI</span>
          that
        </h2>

        <div class="font-geist text-white space-y-4 text-base leading-relaxed max-w-2xl mx-auto">
          <p>
            After a year's break, we're back, and fresher than ever, the Software
            Engineering Week is here to bring you an incredible selection of speakers,
            Sponsors and challenges.
          </p>
          <p>
            Expect four days full of opportunities, learning, and most excitingly, amazing
            prizes, and check it all out right here.
          </p>
        </div>
      </div>

      <div class="w-full">
        <div id="activity-carousel" class="w-full" phx-hook="ActivityCarousel">
          <div
            data-carousel-track
            class="relative left-1/2 -translate-x-1/2 grid grid-flow-col auto-cols-[82vw] gap-3 items-start w-screen max-w-7xl mx-auto px-[9vw] overflow-x-auto overscroll-x-contain snap-x snap-mandatory scrollbar-hide md:auto-cols-[45vw] md:px-[27.5vw] lg:static lg:translate-x-0 lg:w-full lg:max-w-[76.25rem] lg:px-0 lg:grid-flow-row lg:auto-cols-auto lg:grid-cols-4 lg:overflow-visible lg:snap-none"
          >
            <div :for={group <- @activity_card_groups} class={group.class}>
              <.activity_card
                :for={activity <- group.activities}
                data-carousel-card="true"
                data-carousel-index={activity.index}
                data-carousel-clone={to_string(activity.clone)}
                class={
                  if activity.clone,
                    do: "max-w-none snap-center lg:hidden",
                    else: "max-w-none snap-center lg:max-w-74"
                }
                title={activity.title}
                description={activity.description}
                img_src={activity.img_src}
                link={activity.link}
              />
            </div>
          </div>

          <div class="relative left-1/2 -translate-x-1/2 mt-4 flex w-screen items-center justify-center px-1 lg:hidden">
            <div class="max-w-full" role="group" aria-label="Selecionar atividade">
              <div class="flex w-max">
                <button
                  :for={activity <- @activity_dots}
                  type="button"
                  data-carousel-dot
                  aria-label={"Mostrar #{activity.title}"}
                  aria-current={if activity.index == 0, do: "true", else: "false"}
                  class="group flex size-11 shrink-0 items-center justify-center rounded-full focus-visible:outline focus-visible:outline-accent"
                >
                  <span class="size-3 rounded-full bg-white/40 data-[active=true]:bg-accent" />
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  defp activity_card_groups do
    columns = [
      %{
        class: "contents lg:flex lg:flex-col lg:gap-3",
        activities: [
          %{
            index: 0,
            title: "Stands",
            description:
              "As empresas terão balcões pelo recinto para poderes conhecer as oportunidades que têm para ti.",
            img_src: ~p"/images/landing/stands.webp",
            # TODO
            link: ~p"/"
          },
          %{
            index: 1,
            title: "Gameshows",
            description:
              "Concursos ao vivo nos quais podes ser tanto espectador como participante - e, possivelmente, premiado!",
            img_src: ~p"/images/landing/gameshows.webp",
            # TODO
            link: ~p"/"
          }
        ]
      },
      %{
        class: "contents lg:flex lg:flex-col lg:justify-center lg:pt-[calc(50%+0.375rem)]",
        activities: [
          %{
            index: 2,
            title: "Workshops",
            description:
              "Atividades interativas organizadas por oradores e empresas que te convidam a meter as mãos na massa.",
            # TODO: Replace this image because it duplicates the Stands image.
            img_src: ~p"/images/landing/workshops.webp",
            # TODO
            link: ~p"/"
          }
        ]
      },
      %{
        class: "contents lg:flex lg:flex-col lg:gap-3",
        activities: [
          %{
            index: 3,
            title: "Talks",
            description:
              "Palestras temáticas dadas por oradores convidados especiais de empresas de renome.",
            img_src: ~p"/images/landing/talks.webp",
            # TODO
            link: ~p"/"
          },
          %{
            index: 4,
            title: "Panel Discussions",
            description:
              "Mesa redonda com múltiplos convidados que discutem um assunto entre si, criando um momento de aprendizagem.",
            img_src: ~p"/images/landing/panel_discussions.webp",
            # TODO
            link: ~p"/"
          }
        ]
      },
      %{
        class: "contents lg:flex lg:flex-col lg:gap-3 lg:pt-[calc(50%+0.375rem)]",
        activities: [
          %{
            index: 5,
            title: "Leisure",
            description:
              "Focados em ligar-te a toda a gente do evento: tanto colegas como profissionais.",
            img_src: ~p"/images/landing/leisure.webp",
            # TODO
            link: ~p"/"
          },
          %{
            index: 6,
            title: "Nightlife",
            description: "Momentos de descontração e diversão em locais icónicos da cidade.",
            img_src: ~p"/images/landing/nightlife.webp",
            # TODO
            link: ~p"/"
          }
        ]
      }
    ]

    first_activity = columns |> hd() |> Map.fetch!(:activities) |> hd()
    last_activity = columns |> List.last() |> Map.fetch!(:activities) |> List.last()

    columns =
      Enum.map(columns, fn column ->
        Map.update!(column, :activities, fn activities ->
          Enum.map(activities, &Map.put(&1, :clone, false))
        end)
      end)

    [
      %{class: "contents lg:hidden", activities: [Map.put(last_activity, :clone, true)]}
      | columns
    ] ++
      [%{class: "contents lg:hidden", activities: [Map.put(first_activity, :clone, true)]}]
  end
end
