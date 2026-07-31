# frozen_string_literal: true

RSpec.describe ZlbImprint::ImprintTopicSeeder do
  describe ".seed" do
    context "when a staff category is configured" do
      fab!(:staff_category, :category)

      before { SiteSetting.staff_category_id = staff_category.id }

      it "creates the imprint topic in the staff category and records its id" do
        expect { ZlbImprint::ImprintTopicSeeder.seed }.to change { Topic.count }.by(1)

        topic = Topic.find(SiteSetting.zlb_imprint_topic_id)
        expect(topic.title).to eq(I18n.t("imprint_topic.title"))
        expect(topic.category).to eq(staff_category)
      end
    end

    context "when there is no staff category but uncategorized topics are allowed" do
      before do
        SiteSetting.staff_category_id = 0
        SiteSetting.allow_uncategorized_topics = true
      end

      it "creates the imprint topic without a category and records its id" do
        expect { ZlbImprint::ImprintTopicSeeder.seed }.to change { Topic.count }.by(1)

        topic = Topic.find(SiteSetting.zlb_imprint_topic_id)
        expect(topic.title).to eq(I18n.t("imprint_topic.title"))
        expect(topic.category_id).to eq(SiteSetting.uncategorized_category_id)
      end
    end

    context "when there is no staff category and uncategorized topics are not allowed" do
      before do
        SiteSetting.staff_category_id = 0
        SiteSetting.allow_uncategorized_topics = false
      end

      it "does not create a topic or change zlb_imprint_topic_id" do
        expect { ZlbImprint::ImprintTopicSeeder.seed }.not_to change {
          SiteSetting.zlb_imprint_topic_id
        }
      end
    end
  end
end
