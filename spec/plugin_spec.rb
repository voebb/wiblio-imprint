# frozen_string_literal: true

RSpec.describe WiblioImprint do
  fab!(:staff_category, :category)

  before { SiteSetting.staff_category_id = staff_category.id }

  it "seeds just once across activation, background setup and reactivation" do
    expect { enable_current_plugin }.to change { Topic.count }.by(1)
    original_id = SiteSetting.wiblio_imprint_topic_id
    expect do
      Jobs::SeedWiblioImprintTopic.new.execute_onceoff({})
      SiteSetting.wiblio_imprint_enabled = false
      enable_current_plugin
    end.not_to change { Topic.count }
    expect(SiteSetting.wiblio_imprint_topic_id).to eq(original_id)
  end

  it "keeps an existing imprint when its id is set before enabling" do
    original = Fabricate(:post)
    SiteSetting.wiblio_imprint_topic_id = original.topic_id
    expect { enable_current_plugin }.not_to change { Topic.count }
    expect(SiteSetting.wiblio_imprint_topic_id).to eq(original.topic_id)
    expect(original.reload.version).to eq(1)
  end
end
