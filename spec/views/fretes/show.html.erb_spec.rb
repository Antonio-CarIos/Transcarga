require 'rails_helper'

RSpec.describe "fretes/show", type: :view do
  before(:each) do
    assign(:frete, Frete.create!(
      destino: "Destino",
      peso: "9.99",
      transportadora: "Transportadora"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Destino/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/Transportadora/)
  end
end
