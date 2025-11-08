defmodule ForumWeb.PostJSON do
  alias Forum.Posts.Post
  alias ForumWeb.CommentJSON

  @doc """
  Renders a list of posts.
  """
  def index(%{posts: posts}) do
    %{posts: for(post <- posts, do: data(post))}
  end

  @doc """
  Renders a single post.
  """
  def show(%{post: post}) do
    %{data: data(post)}
  end

  def data(%Post{} = post) do
    %{
      id: post.id,
      body: post.body,
      title: post.title,
      user_id: post.user_id,
      comments: for(comment <- post.comments, do: CommentJSON.data(comment))
    }
  end
end
