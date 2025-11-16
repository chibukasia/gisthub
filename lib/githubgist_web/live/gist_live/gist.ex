defmodule GithubgistWeb.GistLive.Gist do
  use GithubgistWeb, :live_view
  alias Githubgist.Gists

  def mount(%{"id" => id}, _session, socket) do
    gist = Gists.get_gist!(socket.assigns[:current_scope], id)
    {:ok, relative_time} = Timex.format(gist.updated_at, "{relative}", :relative)
    gist = Map.put(gist, :relative, relative_time)
    {:ok, assign(socket, gist: gist)}
  end

  def handle_event("delete", %{"id" => id}, socket) do
    case Gists.delete_gist(socket.assigns[:current_scope], id) do
      {:ok, _gist} ->
        socket = put_flash(socket, :info, "Gist deleted")
        {:noreply, push_navigate(socket, to: ~p"/create" )}
      {:error, message} ->
        socket = put_flash(socket, :error, message)
        {:noreply, socket}
    end
  end
end
