class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post, only: [:show, :edit, :update, :destroy]

  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    if @post.save
      flash[:success] = "Post creado correctamente!"
      redirect_to @post
    else
      flash[:error] = @post.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    # 👇 Si viene una nueva imagen en los parámetros, eliminamos la anterior
    if post_params[:image].present?
      @post.image.purge
    end

    if @post.update(post_params)
      flash[:success] = "Post actualizado correctamente!"
      redirect_to @post
    else
      flash[:error] = @post.errors.full_messages.join(", ")
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @post.destroy
      flash[:success] = "El post fue eliminado!"
    else
      flash[:error] = "No se pudo eliminar el post."
    end
    redirect_to posts_path
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:description, :image)
  end
end
