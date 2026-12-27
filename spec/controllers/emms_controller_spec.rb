require 'rails_helper'

RSpec.describe EmmsController, type: :controller do
  let(:current_user) {create(:user)}
  let!(:own_emm) {create(:emm, video: create(:video, user: current_user))}
  let!(:other_emm) {create(:emm)}

  before do
    sign_in(current_user)
  end

  describe 'GET #show' do
    it "自分のEmmは表示できること" do
      get :show, params: {id: own_emm.id}
      expect(response).to have_http_status(:ok)
    end

    it "他人のEmmは見つからないこと" do
      expect {
        get :show, params: {id: other_emm.id}
      }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe 'DELETE #destroy' do
    it "自分のEmmは削除できること" do
      expect {
        delete :destroy, params: {id: own_emm.id}
      }.to change(Emm, :count).by(-1)
    end

    it "他人のEmmは削除できないこと" do
      expect {
        delete :destroy, params: {id: other_emm.id}
      }.to raise_error(ActiveRecord::RecordNotFound)
      expect(Emm.exists?(other_emm.id)).to eq(true)
    end
  end
end
