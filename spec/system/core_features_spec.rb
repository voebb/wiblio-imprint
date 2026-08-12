# frozen_string_literal: true

# Parts of the core features examples can be skipped like so:
#   it_behaves_like "having working core features", skip_examples: %i[login likes]
#
# List of keywords for skipping examples:
# login, likes, profile, topics, topics:read, topics:reply, topics:create,
# search, search:quick_search, search:full_page
#
# For more details, see https://meta.discourse.org/t/-/361381
RSpec.describe "Core features" do
  before { enable_current_plugin }

  # topics:read assumes exactly 4 topics exist; enabling this plugin seeds an
  # additional "Imprint" topic, so those counts no longer hold. We skip the
  # core examples and re-assert the same behaviour below with counts adjusted
  # for the seeded topic.
  it_behaves_like "having working core features", skip_examples: %i[topics:read]

  describe "Topics" do
    fab!(:category) { Fabricate(:category, name: "General") }
    fab!(:topics) { Fabricate.times(3, :topic_with_op, category:) }
    fab!(:topic)
    fab!(:active_user) { Fabricate(:active_user, password: "secure_password") }

    shared_examples "topics:read, adjusted for the seeded imprint topic" do
      it "lists latest topics" do
        # NOTE: With the seeded imprint topic, there's one more topic compared
        # to the 4 from the core examples.
        expect(page).to have_css(".topic-list-item", count: 5)
      end

      it "lists topics for a category" do
        within("#sidebar-section-content-categories") { click_on("General") }
        expect(page).to have_css(".topic-list-item", count: 3)
      end

      it "displays a specific topic" do
        click_on(topics.first.title)
        expect(page).to have_content(topics.first.title)
        expect(page).to have_content(topics.first.first_post.raw)
      end
    end

    context "with an anonymous user" do
      before { visit "/" }

      include_examples "topics:read, adjusted for the seeded imprint topic"
    end

    context "with a logged in user" do
      before do
        sign_in(active_user)
        visit "/"
      end

      include_examples "topics:read, adjusted for the seeded imprint topic"
    end
  end
end
