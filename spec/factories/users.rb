FactoryBot.define do
    factory :user do 
        sequence(:nome_completo) { |n| "Fulano #{n}" }
        sequence(:email) { |n| "fulano#{n}@email.com" }
        sequence(:password) { |n| "senha#{n}" }
    end
end