FactoryBot.define do
  factory :emm do
    video
    sequence(:original_name) { |n| "動画#{n}.emm"}
    sequence(:save_file_name) { |n| "1_20180101000000_#{n}.emm"}
  end
end
