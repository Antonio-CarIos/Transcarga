require 'rails_helper'

RSpec.describe Frete, type: :model do
  subject { build(:frete) }

  describe 'validações' do
    it 'válido com todos campos' do
      expect(subject).to be_valid
    end

   
    context 'ausência de campos (presence)' do 
      it 'inválido com destino ausente' do 
        subject.destino = nil 

        expect(subject).to_not be_valid 

        expect(subject.errors.of_kind?(:destino, :blank)).to be true 
      end

      it 'inválido com peso ausente' do 
        subject.peso = nil 

        expect(subject).to_not be_valid 

        expect(subject.errors.of_kind?(:peso, :blank)).to be true 
      end

      it 'inválido com transportadora ausente' do 
        subject.transportadora = nil 

        expect(subject).to_not be_valid 

        expect(subject.errors.of_kind?(:transportadora, :blank)).to be true 
      end

      it 'inválido com status ausente' do 
        subject.status = nil 

        expect(subject).to_not be_valid

        expect(subject.errors.of_kind?(:status, :blank)).to be true 
      end

    end
    

  end

end
