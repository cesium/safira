defmodule Safira.Repo.Migrations.UpgradeObanJobsToV14 do
  use Ecto.Migration

  # Oban 2.24 queries the `suspended` job state that v14 adds to the enum, so it
  # must run before the new Oban starts. Rolling back to v13 undoes v14 and v13,
  # which leaves the table at v12, where the previous migration put it.
  def up do
    Oban.Migration.up(version: 14)
  end

  def down do
    Oban.Migration.down(version: 13)
  end
end
