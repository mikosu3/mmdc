require 'rails_helper'

RSpec.describe CreditsHelper, type: :helper do
  describe '#get_thumb' do
    it "正しいIDなら埋め込みタグを返すこと" do
      expect(helper.get_thumb("im9")).to include('https://ext.seiga.nicovideo.jp/thumb/im9')
    end

    it "3Dのリンク先が正しいURLであること" do
      expect(helper.get_thumb("td9")).to include('href="https://3d.nicovideo.jp/works/td9"')
    end

    it "登録済みの不正な値は出力しないこと" do
      ["sm9", "im9", "td9"].each do |id|
        expect(helper.get_thumb("#{id}\n\"><script>alert(1)</script>")).to eq("")
      end
    end

    it "ニコニコから取得したタイトルをエスケープすること" do
      xml = REXML::Document.new(<<-XML)
        <nicovideo_thumb_response><thumb>
          <title>&lt;script&gt;alert(1)&lt;/script&gt;</title>
          <watch_url>https://www.nicovideo.jp/watch/sm9</watch_url>
        </thumb></nicovideo_thumb_response>
      XML
      allow(NicovideoAPIWrapper).to receive(:get_thumb_info_xml).and_return(xml)

      expect(helper.get_thumb("sm9")).not_to include("<script>")
    end
  end
end
