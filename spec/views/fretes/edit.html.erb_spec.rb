require 'rails_helper'

RSpec.describe "fretes/edit", type: :view do
  let(:frete) {
    Frete.create!(
      destino: "MyString",
      peso: "9.99",
      transportadora: "MyString"
    )
  }

  before(:each) do
    assign(:frete, frete)
  end

  it "renders the edit frete form" do
    render

    assert_select "form[action=?][method=?]", frete_path(frete), "post" do

      assert_select "input[name=?]", "frete[destino]"

      assert_select "input[name=?]", "frete[peso]"

      assert_select "input[name=?]", "frete[transportadora]"
    end
  end
end
