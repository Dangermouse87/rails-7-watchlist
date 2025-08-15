FactoryBot.define do
  factory :watch_list do
    sequence(:name) { |n| "Watch List #{n}" }
  end
end
