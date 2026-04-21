defmodule Lisiere.Repo do
  use Ecto.Repo,
    otp_app: :lisiere,
    adapter: Ecto.Adapters.Postgres
end
