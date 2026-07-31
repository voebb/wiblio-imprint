# frozen_string_literal: true

RSpec.describe "Imprint" do
  fab!(:guidelines_post, :post)
  fab!(:imprint_post, :post)

  before do
    SiteSetting.guidelines_topic_id = guidelines_post.topic_id
    SiteSetting.zlb_imprint_enabled = true
    SiteSetting.zlb_imprint_topic_id = imprint_post.topic_id
  end

  it "can follow the imprint nav link to the imprint page" do
    visit("/faq")

    expect(page).to have_css(".nav-item-imprint a[href='/imprint']", text: "Imprint")

    click_link("Imprint")

    expect(page).to have_current_path("/imprint")
    expect(page).to have_text(imprint_post.raw)
  end
end
