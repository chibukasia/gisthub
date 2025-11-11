defmodule GithubgistWeb.PageController do
  use GithubgistWeb, :controller

  def home(conn, _params) do
    redirect(conn, to: "/create")
  end
end
