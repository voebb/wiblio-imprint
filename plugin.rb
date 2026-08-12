# frozen_string_literal: true

# name: zlb-imprint
# about: Adds a static imprint page to the site.
# meta_topic_id: TODO
# version: 0.0.1
# authors: bitcrowd
# url: https://github.com/bitcrowd/zlb-imprint
# required_version: 2.7.0

enabled_site_setting :zlb_imprint_enabled

module ::ZlbImprint
  PLUGIN_NAME = "zlb-imprint"
end

require_relative "lib/zlb_imprint/engine"

after_initialize do
  # Code which should run after Rails has finished booting
  add_topic_static_page("zlb-imprint") { |controller| "zlb_imprint_topic_id" }

  on_enabled_change { |_old_value, new_value| ZlbImprint::ImprintTopicSeeder.seed if new_value }
end
