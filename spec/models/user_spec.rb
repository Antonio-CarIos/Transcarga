require 'rails_helper'

RSpec.describe User, type: :model do
  subject { build(:user) }

  describe 'validações' do 
    it 'válido quando tem todos campos' do
      expect(subject).to be_valid
    end

    context 'ausência de campo (presence)' do 
      it 'inválido com nome completo ausente' do 
        subject.nome_completo = nil 

        expect(subject).to_not be_valid

        expect(subject.errors.of_kind?(:nome_completo, :blank)).to be true 
      end

      it 'inválido com email ausente' do 
        subject.email = nil 

        expect(subject).to_not be_valid 
      end

      it 'inválido com senha ausente' do 
        subject.password = nil 

        expect(subject).to_not be_valid 
      end

    end

    context 'unicidade (uniqueness)' do 
      it 'inválido com email duplicado' do
        create(:user, email: "usuarioduplicado@email.com")

        usuario_email_duplicado = build(:user, email: "usuarioduplicado@email.com" )

        expect(usuario_email_duplicado).to_not be_valid 

        expect(usuario_email_duplicado.errors.of_kind?(:email, :taken)).to be true 
      end
    end
    
  end
end
