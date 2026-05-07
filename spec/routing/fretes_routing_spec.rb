require "rails_helper"

RSpec.describe FretesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/fretes").to route_to("fretes#index")
    end

    it "routes to #new" do
      expect(get: "/fretes/new").to route_to("fretes#new")
    end

    it "routes to #show" do
      expect(get: "/fretes/1").to route_to("fretes#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/fretes/1/edit").to route_to("fretes#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/fretes").to route_to("fretes#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/fretes/1").to route_to("fretes#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/fretes/1").to route_to("fretes#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/fretes/1").to route_to("fretes#destroy", id: "1")
    end
  end
end
