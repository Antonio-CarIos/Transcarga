FactoryBot.define do 
    factory :frete do 
        destino { "Mossoró" }
        peso { 20.0 }
        transportadora { "ASSU" }
        status { 'entregue' }
    end 
end