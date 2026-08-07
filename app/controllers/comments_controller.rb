class CommentsController < ApplicationController
  def create
    @comment = current_user.comments.build(comment_params)
    
    if @comment.save
      # 成功時：「コメントを作成しました」を組み立ててセット
      flash.now[:success] = t('defaults.flash_message.created', item: Comment.model_name.human)
    else
      # ★失敗時：「コメントを作成出来ませんでした」を組み立ててセット
      flash.now[:danger] = t('defaults.flash_message.not_created', item: Comment.model_name.human)
    end
  end

  def destroy
    @comment = current_user.comments.find(params[:id])
    @comment.destroy!
  end

  private

  def comment_params
    params.require(:comment).permit(:body).merge(board_id: params[:board_id])
  end
end


