require 'rails_helper'

RSpec.describe "fretes/new", type: :view do
  before(:each) do
    assign(:frete, Frete.new(
      destino: "MyString",
      peso: "9.99",
      transportadora: "MyString"
    ))
  end

  it "renders new frete form" do
    render

    assert_select "form[action=?][method=?]", fretes_path, "post" do

      assert_select "input[name=?]", "frete[destino]"

      assert_select "input[name=?]", "frete[peso]"

      assert_select "input[name=?]", "frete[transportadora]"
    end
  end
end
