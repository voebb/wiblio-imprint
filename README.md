# ZLB Imprint Plugin

| Discourse version | Status                                                                                                                                                                        |
| ----------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `release`         | [![Daily build](https://github.com/voebb/zlb-imprint/actions/workflows/daily-build.yml/badge.svg)](https://github.com/voebb/zlb-imprint/actions/workflows/daily-build.yml)    |
| `latest`          | [![Weekly build](https://github.com/voebb/zlb-imprint/actions/workflows/weekly-build.yml/badge.svg)](https://github.com/voebb/zlb-imprint/actions/workflows/weekly-build.yml) |

This plugin adds a static imprint page. It works similarly to Discourse's TOS page:

- a topic holding the contents of the imprint page is seeded once and its ID is set as a hidden `zlb_imprint_topic_id`
- a static imprint page displaying the topic's post's content is reachable under `/imprint`
- an "Imprint" nav item is added to the navigation on the `/about`, `/tos`... pages

Note:

The seeding requires a staff category to be present (`staff_category_id` setting needs to point to an existing category), or the `allow_uncategorized_topics` setting must be true. In the first case, the imprint topic will belong to the staff category, in the second case to the uncategorized category.
If none of these conditions are met, the seeding will fail. You can either set the `zlb_imprint_topic_id` from the console to an existing topic (of any category) or you can adjust your settings to meet one of the requirements for the seeding and reseed again.

## Reseeding

You can reseed the imprint topic and set it's ID as `zlb_imprint_topic_id` from the console like this:

```
ZlbImprint::ImprintTopicSeeder.seed!
```

Note: This will create a NEW topic.

## Development

The plugin requires the Discourse app around it for local development.

### Setup

1. [Set up Discourse for local development](https://meta.discourse.org/t/set-up-a-local-discourse-development-environment/182882)
2. Clone this repo into the `discourse/plugins/` folder
3. Migrate the database including migrations from plugins: `LOAD_PLUGINS=1 bin/rails db:migrate`
4. Make sure the plugin is enabled in `admin/plugins`

### Tests

From the root of the `discourse` repo, run:

- `bin/rspec [<plugins/zlb-imprint/path-to-spec-files>]` to run Ruby tests
- `bin/qunit [<path-to-tests>]` to run JavaScript tests

Visit http://localhost:4200/tests to run JavaScript acceptance tests in the browser.

#### System tests

To run system tests in a headfull browser for debugging, set `PLAYWRIGHT_HEADLESS=0`.

### Linting & Formatting

From the root of the `discourse` repo, run:

- `bin/lint plugins/zlb-imprint` for linting
- `bin/lint --fix plugins/zlb-imprint` for formatting

## Deployment

| Environment | URL                         | Deploy method  |
| ----------- | --------------------------- | -------------- |
| staging     | https://staging.wiblio.org/ | automatic      |
| production  | https://wiblio.org/         | manual trigger |

Pushing to the `main` and any `d-compat/*` branch automatically triggers a deployment to the `staging` environment. Discourse [compatibility mechanism](https://meta.discourse.org/t/pinning-plugin-and-theme-versions-for-older-discourse-installs-d-compat-branches/272665) then chooses which branch to use for building the Docker image.

If a `d-compat/` branch exists for the [version of Discourse](https://releases.discourse.org/) currently running on `staging`, the tip of that branch is what will be deployed to `staging`. This means that changes may need to be backported from `main` to a `d-compat` branch in order to actually be deployed.

Deploying to `production` is promoting an image from `staging` to `production` and needs manual action from somebody at infra.run.

### Add Deployment

To add the plugin to a Discourse instance from ZLB managed by infra.run, follow the guide in the [wiki](https://zlb.openproject.eu/projects/d30-umsetzung-hosting-betrieb-and-entwicklung/wiki/deployments#op-frag-deployment).

To add the plugin to another Discourse instance follow the guide to [install plugins on a self-hosted site](https://meta.discourse.org/t/install-plugins-on-a-self-hosted-site/19157). Use a GitHub personal access token with read access to the repository for the Git URL:

```yml
hooks:
  after_code:
    - exec:
        cd: "$home/plugins"
        cmd:
          - git clone https://<token>@github.com/voebb/zlb-imprint.git
```
