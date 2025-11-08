defmodule Githubgist.Repo do
  use Ecto.Repo,
    otp_app: :githubgist,
    adapter: Ecto.Adapters.Postgres
end
