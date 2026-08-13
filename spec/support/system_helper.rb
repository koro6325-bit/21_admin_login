module SystemHelper
  def login_as(user)
    # ユーザーが管理者の場合は、管理画面用のログイン処理を行う
    if user.admin?
      visit admin_login_path
      fill_in 'メールアドレス', with: user.email
      fill_in 'パスワード', with: '12345678'
      click_button 'ログイン'
    else
      # 一般ユーザーの場合は従来の処理を行う
      visit root_path
      click_link "ログイン"
      fill_in 'メールアドレス', with: user.email
      fill_in 'パスワード', with: '12345678'
      click_button 'ログイン'
      Capybara.assert_current_path("/boards", ignore_query: true)
    end
  end
end

RSpec.configure do |config|
  config.include SystemHelper
end
