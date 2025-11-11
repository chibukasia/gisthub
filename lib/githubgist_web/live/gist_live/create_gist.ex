defmodule GithubgistWeb.GistLive.CreateGist do
  use GithubgistWeb, :live_view
  import Phoenix.HTML.FormField
  alias Githubgist.{Gists, Gists.Gist}



  def mount(_params, _sessions, socket) do
    scope = socket.assigns[:current_scope]
    socket= assign(
      socket,
      form: to_form(Gists.change_gist(scope, %Gist{}, %{}))
    )
    {:ok, socket}
  end
end
