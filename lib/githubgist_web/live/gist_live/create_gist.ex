defmodule GithubgistWeb.GistLive.CreateGist do
  use GithubgistWeb, :live_view
  alias Githubgist.{Gists, Gists.Gist}



  def mount(_params, _sessions, socket) do
    scope = socket.assigns[:current_scope]
    socket =
      assign(
        socket,
        form: to_form(Gists.change_gist(scope, %Gist{}, %{}))
      )

    {:ok, socket}
  end

  def handle_event("create", %{"gist" => params}, socket) do
    case Gists.create_gist(socket.assigns.current_scope.user, socket.assigns.current_scope, params) do
      {:ok, gist} ->
        changeset = Gists.change_gist(socket.assigns.current_scope, %Gist{}, %{})
        socket = push_event(socket, "clear-textareas",  %{})
        socket = assign(socket, :form, to_form(changeset))
        {:noreply, push_navigate(socket, to: ~p"/gist?#{[id: gist.id]}")}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, :form, to_form(changeset))}
    end
  end

  def handle_event("validate", %{"gist" => params}, socket) do
    changeset = Gists.change_gist(socket.assigns.current_scope, %Gist{}, params)
                |> Map.put(:action, :validate)
    {:noreply, assign(socket, :form, to_form(changeset))}
  end
end
