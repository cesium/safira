defmodule SafiraWeb.Landing.HomeLive.Components.InfoSection do
  @moduledoc """
  Info section component showcasing event activities in a bento grid layout.
  """
  use SafiraWeb, :component

  import SafiraWeb.Landing.Components.ActivityCard

  def info_section(assigns) do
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
        <div class="grid grid-cols-4 gap-3 items-start w-full max-w-7xl mx-auto">

    <!-- COLUNA 1 -->
          <div class="flex flex-col gap-3">
            <.activity_card
              title="Stands"
              description="As empresas terão balcões pelo recinto para poderes conhecer as oportunidades que têm para ti."
              link={~p"/images/landing/stands.webp"}
            />
            <.activity_card
              title="Gameshows"
              description="Concursos ao vivo nos quais podes ser tanto espectador como participante - e, possivelmente, premiado!"
              link={~p"/images/landing/gameshows.webp"}
            />
          </div>
          <!-- COLUNA 2 (O cartão central desfasado) -->
          <div class=" flex flex-col justify-center pt-[calc(50%+0.375rem)]">
            <.activity_card
              title="Workshops"
              description="Atividades interativas organizadas por oradores e empresas que te convidam a meter as mãos na massa."
              link={~p"/images/landing/workshops.webp"}
            />
          </div>
          <!-- COLUNA 3 -->
          <div class="flex flex-col gap-3">
            <.activity_card
              title="Talks"
              description="Palestras temáticas dadas por oradores convidados especiais de empresas de renome."
              link={~p"/images/landing/talks.webp"}
            />
            <.activity_card
              title="Panel Discussions"
              description="Mesa redonda com múltiplos convidados que discutem um assunto entre si, criando um momento de aprendizagem."
              link={~p"/images/landing/panel_discussions.webp"}
            />
          </div>
          <!-- COLUNA 4 -->
          <div class="flex flex-col gap-3 pt-[calc(50%+0.375rem)]">
            <.activity_card
              title="Leisure"
              description="Focados em ligar-te a toda a gente do evento: tanto colegas como profissionais."
              link={~p"/images/landing/leisure.webp"}
            />
            <.activity_card
              title="Nightlife"
              description="Momentos de descontração e diversão em locais icónicos da cidade."
              link={~p"/images/landing/nightlife.webp"}
            />
          </div>
        </div>
      </div>
    </div>
    """
  end
end
