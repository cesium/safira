defmodule SafiraWeb.EmailView do
  use Phoenix.Component

  import Phoenix.HTML, only: [raw: 1]

  embed_templates "../templates/email/*"
end
