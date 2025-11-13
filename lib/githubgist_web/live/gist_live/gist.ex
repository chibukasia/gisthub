defmodule GithubgistWeb.GistLive.Gist do
  use GithubgistWeb, :live_view
  alias Githubgist.Gists

  def mount(%{"id" => id}, _session, socket) do
    gist = Gists.get_gist!(socket.assigns[:current_scope], id)
    {:ok, assign(socket, gist: gist)}
  end
end
