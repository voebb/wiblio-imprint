# frozen_string_literal: true

RSpec.describe "Core features" do
  fab!(:staff_category) { Fabricate(:private_category, group: Fabricate(:group)) }

  before do
    SiteSetting.staff_category_id = staff_category.id
    enable_current_plugin
  end

  it_behaves_like "having working core features"
end
