require "rails_helper"

RSpec.describe("Api::MyData") do
  let(:user) { create(:user) }

  describe "GET /api/my_data" do
    context "when logged in" do
      before { sign_in(user) }

      it "returns user id" do
        get("/api/my_data")

        json = response.parsed_body
        expect(json["my_data"]["id"]).to(eq(user.id))
      end

      it "returns user email" do
        get("/api/my_data")

        json = response.parsed_body
        expect(json["my_data"]["email"]).to(eq(user.email))
      end
    end

    context "when not logged in" do
      it "returns 401" do
        get("/api/my_data")

        expect(response).to(have_http_status(:unauthorized))
      end
    end
  end
end
