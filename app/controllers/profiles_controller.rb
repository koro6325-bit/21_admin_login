class ProfilesController < ApplicationController
  before_action :set_user, only: %i[show edit update]

  def show; end

  def edit; end

  def update
    if @user.update(user_params)
      # テストが期待する正確な文言を直接指定してリダイレクト
      redirect_to profile_path, success: 'ユーザーを更新しました'
    else
      # テストが期待する正確な文言（「出来」が漢字）を直接指定してエラー表示
      flash.now[:danger] = 'ユーザーを更新出来ませんでした'
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find(current_user.id)
  end

  def user_params
    # 今回追加したアバター用項目（:avatar, :avatar_cache）をしっかり許可
    params.require(:user).permit(:email, :last_name, :first_name, :avatar, :avatar_cache)
  end
end

