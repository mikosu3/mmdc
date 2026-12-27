require 'rails_helper'

RSpec.describe VideosController, type: :controller do
  render_views

  let(:current_user) {create(:user)}
  let(:video) {create(:video)}

  context 'ログインしている場合' do
    before do
      sign_in(current_user)
    end

    describe 'GET #index' do
      subject {get :index}
      it "正しくページが表示されること" do
        expect(subject).to render_template :index
      end
    end

    describe 'DELETE #destroy_all' do
      let(:own_video) {create(:video, user: current_user)}

      it "自分の動画だけが削除され、他人の動画は残ること" do
        delete :destroy_all, params: {ids: [own_video.id, video.id]}

        expect(own_video.reload.is_show).to eq(false)
        expect(video.reload.is_show).to eq(true)
      end

      context 'CSRF対策が有効な場合' do
        around do |example|
          original = ActionController::Base.allow_forgery_protection
          ActionController::Base.allow_forgery_protection = true
          begin
            example.run
          ensure
            ActionController::Base.allow_forgery_protection = original
          end
        end

        it "トークンがなければ拒否され、削除されないこと" do
          expect {
            delete :destroy_all, params: {ids: [own_video.id]}
          }.to raise_error(ActionController::InvalidAuthenticityToken)
          expect(own_video.reload.is_show).to eq(true)
        end
      end
    end

  end

end
