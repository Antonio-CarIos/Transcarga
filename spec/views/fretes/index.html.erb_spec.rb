require 'rails_helper'

RSpec.describe "fretes/index", type: :view do
  before(:each) do
    assign(:fretes, [
      Frete.create!(
        destino: "Destino",
        peso: "9.99",
        transportadora: "Transportadora"
      ),
      Frete.create!(
        destino: "Destino",
        peso: "9.99",
        transportadora: "Transportadora"
      )
    ])
  end

  it "renders a list of fretes" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Destino".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Transportadora".to_s), count: 2
  end
end
