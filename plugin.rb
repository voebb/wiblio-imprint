# frozen_string_literal: true

# name: wiblio-imprint
# about: Publish an editable imprint at /imprint and link it from the site information pages.
# version: 1.0.0
# authors: Wiblio
# required_version: 2026.11.0

# Original by bitcrowd. Further development by enstef.

enabled_site_setting :wiblio_imprint_enabled

module ::WiblioImprint
  PLUGIN_NAME = "wiblio-imprint"
end

require_relative "lib/wiblio_imprint/engine"

after_initialize do
  add_topic_static_page("wiblio-imprint") do
    raise Discourse::NotFound unless SiteSetting.wiblio_imprint_enabled
    "wiblio_imprint_topic_id"
  end

  on_enabled_change { |_old_value, enabled| WiblioImprint::ImprintTopicSeeder.seed if enabled }
end
