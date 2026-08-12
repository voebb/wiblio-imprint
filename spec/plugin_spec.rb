# frozen_string_literal: true

RSpec.describe ZlbImprint do
  describe "on_enabled_change" do
    fab!(:staff_category, :category)

    before do
      SiteSetting.staff_category_id = staff_category.id
      allow(ZlbImprint::ImprintTopicSeeder).to receive(:seed).and_call_original
    end

    it "seeds the imprint topic when the plugin is enabled" do
      expect { enable_current_plugin }.to change { Topic.count }.by(1)
      expect(ZlbImprint::ImprintTopicSeeder).to have_received(:seed)
    end

    it "does not seed again when the plugin is enabled a second time" do
      enable_current_plugin

      expect { enable_current_plugin }.not_to change { Topic.count }
    end
  end
end
