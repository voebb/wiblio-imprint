# frozen_string_literal: true

RSpec.describe "Imprint page" do
  fab!(:imprint_post, :post)

  before { SiteSetting.wiblio_imprint_topic_id = imprint_post.topic_id }

  it "serves the configured post at the existing public URL" do
    enable_current_plugin
    get "/imprint"
    expect(response.status).to eq(200)
    expect(response.body).to include(imprint_post.cooked)
  end

  it "stops serving the post when the plugin is disabled" do
    enable_current_plugin
    SiteSetting.wiblio_imprint_enabled = false
    get "/imprint"
    expect(response.status).to eq(404)
    expect(response.body).not_to include(imprint_post.cooked)
  end

  it "returns not found when the configured topic was removed" do
    enable_current_plugin
    imprint_post.topic.trash!
    get "/imprint.html", xhr: true
    expect(response.status).to eq(404)
  end
end
