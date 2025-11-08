defmodule GithubgistWeb.PageController do
  use GithubgistWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
