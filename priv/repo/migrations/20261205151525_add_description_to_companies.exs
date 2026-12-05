defmodule Safira.Repo.Migrations.AddDescriptionToCompanies do
  use Ecto.Migration

  def change do
    alter table(:companies) do
      add :description, :text
    end
  end
end
