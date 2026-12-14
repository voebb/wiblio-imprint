# Wiblio Imprint

Wiblio Imprint is a fork of [ZLB Imprint](https://github.com/voebb/zlb-imprint),
originally developed by bitcrowd and the ZLB Imprint contributors. The Git
history includes their work through `e9f80f0`. The original MIT license is in
[LICENSE](LICENSE).

The plugin publishes the first post of one configured topic at `/imprint`.
It links to that page from the site information and legal pages. The link uses
Discourse's static page outlets and Ember routing. The standard FAQ template
also renders the imprint. Disabling the plugin removes its navigation entry and
makes direct requests return HTTP 404. The topic and its revisions are retained.

## Setup

Install as `plugins/wiblio-imprint` on Discourse 2026.11 or later.
`wiblio_imprint_enabled` defaults to false. On first activation the plugin
creates a placeholder topic in the staff category. If there is no staff category,
creation requires uncategorized topics to be allowed. Edit the first post to
supply the intended public content.

The page publishes the first post even when the source category is restricted.
Only select a topic whose first post can be published. If a configured topic has
been removed, the page returns HTTP 404. Restore the topic or assign another
reviewed topic before enabling the page.

## Replacing the original plugin

1. Record the original plugin's enabled state and imprint topic ID. Confirm the
   title and first post. Keep a backup for rollback.
2. Replace the old plugin in the build. Only one plugin can own `/imprint`.
3. With the new plugin still disabled, set the hidden
   `SiteSetting.wiblio_imprint_topic_id` to the recorded ID in the Rails console.
4. Restore the original enabled state last. Verify the URL, first post and
   revision, and confirm there is a single navigation link.

This upgrade reuses the topic without a schema migration. No external
notification credentials are required.

## Verification

From an isolated Discourse test checkout, run

```sh
LOAD_PLUGINS=1 bin/rspec plugins/wiblio-imprint/spec
bin/qunit --standalone --target wiblio-imprint
bin/lint plugins/wiblio-imprint
```

The weekday job checks `release` and the Sunday job checks `latest`.
The Monday or manual compatibility workflow tests the default-branch commit
against the exact stable Discourse release revision before creating a missing
`d-compat/YYYY.M` branch. Existing branches are tested at their current tip.
