class Frete < ApplicationRecord

    enum :status, {
        ativo: 'ativo',
        pendente: 'pendente',
        entregue: 'entregue'
    }

    validates :destino, :peso, :transportadora, :status, presence: true 
    

end
