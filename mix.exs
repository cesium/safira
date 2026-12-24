defmodule Safira.MixProject do
  use Mix.Project

  def project do
    [
      app: :safira,
      version: "0.1.0",
      elixir: "~> 1.19",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      listeners: [Phoenix.CodeReloader],
      aliases: aliases(),
      deps: deps()
    ]
  end

  # Configuration for the OTP application.
  #
  # Type `mix help compile.app` for more information.
  def application do
    [
      mod: {Safira.Application, []},
      extra_applications: [:logger, :runtime_tools]
    ]
  end

  # Specifies which paths to compile per environment.
  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  # Specifies your project dependencies.
  #
  # Type `mix help deps` for examples and options.
  defp deps do
    [
      # core
      {:phoenix, "~> 1.8.19"},
      {:phoenix_live_view, "~> 1.2.18"},
      {:phoenix_live_reload, "~> 1.7.0", only: :dev},

      # database
      {:ecto_sql, "~> 3.15.0"},
      {:phoenix_ecto, "~> 4.7.1"},
      {:postgrex, ">= 0.0.0"},
      {:flop, "~> 0.29.2"},

      # security
      {:bcrypt_elixir, "~> 4.0.0"},

      # uploads
      {:waffle_ecto, "~> 0.1.0"},
      {:waffle, "~> 2.1.0"},
      {:ex_aws, "~> 2.8.3"},
      {:ex_aws_s3, "~> 2.6.1"},
      {:hackney, "~> 4.15.0"},
      {:httpoison, "~> 3.0.0"},
      {:sweet_xml, "~> 0.7.5"},
      {:zstream, "~> 0.6.7"},

      # mailer
      {:swoosh, "~> 1.32.0"},
      {:gen_smtp, "~>1.3.0"},
      {:phoenix_html, "~> 4.4.0"},
      {:finch, "~> 0.25.0"},

      # tools
      {:qrcode_ex, "~> 0.1.1"},
      {:credo, "~> 1.7.19", only: [:dev, :test], runtime: false},
      {:faker, "~> 0.19.0"},
      {:earmark, "~> 1.4.50"},

      # frontend
      {:tailwind, "~> 0.5.2", runtime: Mix.env() == :dev},
      {:heroicons,
       github: "tailwindlabs/heroicons",
       tag: "v2.2.0",
       sparse: "optimized",
       app: false,
       compile: false,
       depth: 1},
      {:fontawesome,
       github: "FortAwesome/Font-Awesome",
       tag: "7.3.1",
       sparse: "svgs",
       app: false,
       compile: false,
       depth: 1},
      {:esbuild, "~> 0.10.1", runtime: Mix.env() == :dev},
      {:live_select, "~> 1.7.5"},

      # monitoring
      {:telemetry_metrics, "~> 1.2.0"},
      {:telemetry_poller, "~> 1.3.0"},
      {:phoenix_live_dashboard, "~> 0.9.1"},

      #  utilities
      {:gettext, "~> 1.1"},
      {:jason, "~> 1.4"},
      {:timex, "~> 4.0.0"},
      {:nimble_csv, "~> 1.3.1"},

      # server
      {:bandit, "~> 1.16.0"},
      {:dns_cluster, "~> 0.3.1"},

      # jobs
      {:oban, "~> 2.24.3"},

      # testing
      {:lazy_html, ">= 0.1.0", only: :test}
    ]
  end

  # Aliases are shortcuts or tasks specific to the current project.
  # For example, to install project dependencies and perform other setup tasks, run:
  #
  #     $ mix setup
  #
  # See the documentation for `Mix` for more info on aliases.
  defp aliases do
    [
      setup: ["deps.get", "ecto.setup", "assets.setup", "assets.build"],
      "ecto.seed": ["run priv/repo/seeds.exs"],
      "ecto.setup": ["ecto.create", "ecto.migrate", "run priv/repo/seeds.exs"],
      "ecto.reset": ["ecto.drop", "ecto.setup"],
      test: ["ecto.create --quiet", "ecto.migrate --quiet", "test"],
      "assets.setup": ["tailwind.install --if-missing", "esbuild.install --if-missing"],
      "assets.build": ["tailwind safira", "esbuild safira"],
      "assets.deploy": [
        "tailwind safira --minify",
        "esbuild safira --minify",
        "phx.digest"
      ],
      lint: ["credo --all --strict"]
    ]
  end
end
