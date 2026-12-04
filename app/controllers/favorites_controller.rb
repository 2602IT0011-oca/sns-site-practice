class FavoritesController < ApplicationController
  before_action :authenticate_user!

  def create
    @post = Post.find(params[:post_id])

    @favorite = current_user.favorites.build(post: @post)

    if @favorite.save
      redirect_back fallback_location: posts_path,
                    notice: "お気に入りに追加しました。"
    else
      redirect_back fallback_location: posts_path,
                    alert: "お気に入りに追加できませんでした。"
    end
  end

  def destroy
    @favorite = current_user.favorites.find(params[:id])
    @favorite.destroy

    redirect_back fallback_location: posts_path,
                  notice: "お気に入りを解除しました。"
  end
end