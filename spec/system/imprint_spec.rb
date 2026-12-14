# frozen_string_literal: true

RSpec.describe "Imprint navigation" do
  fab!(:guidelines_post, :post)
  fab!(:imprint_post, :post)
  fab!(:privacy_post, :post)
  fab!(:tos_post, :post)

  before do
    SiteSetting.guidelines_topic_id = guidelines_post.topic_id
    SiteSetting.privacy_topic_id = privacy_post.topic_id
    SiteSetting.tos_topic_id = tos_post.topic_id
    SiteSetting.wiblio_imprint_topic_id = imprint_post.topic_id
    enable_current_plugin
  end

  it "keeps one imprint link across static pages and marks only its own page active" do
    visit "/about"
    expect(page).to have_css(".nav-pills a[href='/imprint']", count: 1)
    find(".nav-pills a[href='/imprint']").click
    expect(page).to have_current_path("/imprint")
    expect(page).to have_css(".nav-pills .active[href='/imprint']", text: "Imprint")
    expect(page).to have_css("[itemprop=mainContentOfPage]", text: imprint_post.raw)

    %w[tos privacy].each do |target|
      find(".nav-pills a[href='/#{target}']").click
      expect(page).to have_current_path("/#{target}")
      expect(page).to have_css(".nav-pills a[href='/imprint']", count: 1)
      expect(page).to have_no_css(".nav-pills .active[href='/imprint']")
    end

    visit "/faq"
    expect(page).to have_css(".nav-pills a[href='/imprint']", count: 1)
  end
end
