class PostsController < ApplicationController
  before_action :authorize_author!, except: %i[index show]
  before_action :set_post, only: %i[show edit update destroy]

  def index
    @posts =
      if current_user.author?
        Post.all
      else
        Post.published
      end
  end

  def show
    @post_insight = @post.post_insight
    redirect_to posts_path unless @post.published? || current_user.author?
  end
  
  def new
    @post = current_user.posts.new
  end

  def create
    @post = current_user.posts.new(post_params)

    if @post.save
      Ai::AnalyzePostJob.perform_later(@post.id)
      redirect_to @post, notice: "Post created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Post updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "Post deleted"
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :body, :status, :category_id)
  end
end
