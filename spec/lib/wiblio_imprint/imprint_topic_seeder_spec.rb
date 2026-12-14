# frozen_string_literal: true

RSpec.describe WiblioImprint::ImprintTopicSeeder do
  describe ".seed!" do
    context "when a staff category is configured" do
      fab!(:staff_category, :category)

      before { SiteSetting.staff_category_id = staff_category.id }

      it "creates the imprint topic in the staff category and records its id" do
        expect { WiblioImprint::ImprintTopicSeeder.seed! }.to change { Topic.count }.by(1)

        topic = Topic.find(SiteSetting.wiblio_imprint_topic_id)
        expect(topic.title).to eq(I18n.t("wiblio_imprint_topic.title"))
        expect(topic.category).to eq(staff_category)
      end
    end

    context "when there is no staff category but uncategorized topics are allowed" do
      before do
        SiteSetting.staff_category_id = 0
        SiteSetting.allow_uncategorized_topics = true
      end

      it "creates the imprint topic without a category and records its id" do
        expect { WiblioImprint::ImprintTopicSeeder.seed! }.to change { Topic.count }.by(1)

        topic = Topic.find(SiteSetting.wiblio_imprint_topic_id)
        expect(topic.title).to eq(I18n.t("wiblio_imprint_topic.title"))
        expect(topic.category_id).to eq(SiteSetting.uncategorized_category_id)
      end
    end

    context "when there is no staff category and uncategorized topics are not allowed" do
      before do
        SiteSetting.staff_category_id = 0
        SiteSetting.allow_uncategorized_topics = false
      end

      it "does not create a topic or change wiblio_imprint_topic_id" do
        expect { WiblioImprint::ImprintTopicSeeder.seed! }.not_to change {
          SiteSetting.wiblio_imprint_topic_id
        }
      end
    end
  end

  describe ".seed" do
    fab!(:staff_category, :category)

    before { SiteSetting.staff_category_id = staff_category.id }

    context "when the plugin is disabled" do
      before { SiteSetting.stubs(:wiblio_imprint_enabled).returns(false) }

      it "does not create a topic" do
        expect { WiblioImprint::ImprintTopicSeeder.seed }.not_to change { Topic.count }
      end
    end

    context "when the plugin is enabled" do
      before { SiteSetting.stubs(:wiblio_imprint_enabled).returns(true) }

      context "when the topic has already been seeded" do
        before { SiteSetting.wiblio_imprint_topic_id = Fabricate(:topic).id }

        it "does not create another topic" do
          expect { WiblioImprint::ImprintTopicSeeder.seed }.not_to change { Topic.count }
        end
      end

      context "when the topic has not been seeded yet" do
        it "creates the imprint topic" do
          expect { WiblioImprint::ImprintTopicSeeder.seed }.to change { Topic.count }.by(1)

          topic = Topic.find(SiteSetting.wiblio_imprint_topic_id)
          expect(topic.category).to eq(staff_category)
        end
      end
    end
  end
end
