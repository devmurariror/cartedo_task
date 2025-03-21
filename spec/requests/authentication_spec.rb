require "rails_helper"
    Rspec.describe "Authentication", type: :request do
        let(:user) User.create(name: "John", email: "test@example.com", password: "password", role: "admin")
        describe "POST /register" do
            it "creates a new user" do
                post "api/v1/register", params: { name: "Jane", email: "jane@example.com", password: "password", role: "admin"}
                expect(response).to have_http_status(:created)
            end
        end
    end
end