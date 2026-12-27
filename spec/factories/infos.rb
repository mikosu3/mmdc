FactoryBot.define do
  factory :info do
    date { Date.new(2018, 1, 1) }
    sequence(:title) { |n| "お知らせ#{n}号"}
    note { "本文" }
  end
end
