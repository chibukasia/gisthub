defmodule Githubgist.CommentsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Githubgist.Comments` context.
  """

  @doc """
  Generate a comment.
  """
  def comment_fixture(scope, attrs \\ %{}) do
    attrs =
      Enum.into(attrs, %{
        markup_text: "some markup_text"
      })

    {:ok, comment} = Githubgist.Comments.create_comment(scope, attrs)
    comment
  end
end
