defmodule Forum.CommentsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Forum.Comments` context.
  """

  @doc """
  Generate a comment.
  """
  def comment_fixture(attrs \\ %{}) do
    {:ok, comment} =
      attrs
      |> Enum.into(%{
        body: "some body"
      })
      |> Forum.Comments.create_comment()

    comment
  end
end
