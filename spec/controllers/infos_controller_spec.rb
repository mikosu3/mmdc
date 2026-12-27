require 'rails_helper'

RSpec.describe InfosController, type: :controller do
  let!(:info) {create(:info)}

  describe 'DELETE #destroy' do
    subject {delete :destroy, params: {id: info.id}}

    it "未ログインなら削除されず、トップへ遷移すること" do
      expect {subject}.not_to change(Info, :count)
      expect(response).to redirect_to root_path
    end

    it "一般ユーザーなら削除されず、トップへ遷移すること" do
      sign_in(create(:user))
      expect {subject}.not_to change(Info, :count)
      expect(response).to redirect_to root_path
    end

    it "管理者なら削除できること" do
      sign_in(create(:user, is_admin: true))
      expect {subject}.to change(Info, :count).by(-1)
      expect(response).to redirect_to infos_url
    end
  end

  describe 'GET #new' do
    it "未ログインならトップへ遷移すること" do
      get :new
      expect(response).to redirect_to root_path
    end
  end
end
