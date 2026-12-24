import Config

config :logger, :console, format: "[$level] $message\n"

config :waffle,
  storage: Waffle.Storage.S3,
  bucket: {:system, "AWS_S3_BUCKET"},
  asset_host: {:system, "ASSET_HOST"}

config :ex_aws,
  json_codec: Jason,
  access_key_id: {:system, "AWS_ACCESS_KEY_ID"},
  secret_access_key: {:system, "AWS_SECRET_ACCESS_KEY"},
  region: {:system, "AWS_REGION"},
  s3: [
    scheme: "https://",
    host: {:system, "ASSET_HOST"},
    region: {:system, "AWS_REGION"},
    access_key_id: {:system, "AWS_ACCESS_KEY_ID"},
    secret_access_key: {:system, "AWS_SECRET_ACCESS_KEY"}
  ]

config :swoosh, :api_client, Swoosh.ApiClient.Hackney

config :safira, Safira.Mailer, adapter: Swoosh.Adapters.ExAwsAmazonSES

# force_ssl is read at compile time, so it has to stay here. The endpoint url
# comes from PHX_HOST in config/runtime.exs.
config :safira, SafiraWeb.Endpoint,
  force_ssl: [rewrite_on: [:x_forwarded_proto]],
  cache_static_manifest: "priv/static/cache_manifest.json"
