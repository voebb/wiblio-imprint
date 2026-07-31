import { visit } from "@ember/test-helpers";
import { test } from "qunit";
import staticFixtures from "discourse/tests/fixtures/static-fixtures";
import { acceptance } from "discourse/tests/helpers/qunit-helpers";

acceptance(
  "ZLB Imprint | imprint nav item (topic configured)",
  function (needs) {
    needs.settings({ zlb_imprint_enabled: true, zlb_imprint_topic_id: 42 });
    needs.pretender((server) => {
      server.get("/faq.html", () => [200, {}, staticFixtures["faq.html"]]);
      server.get("/imprint.html", () => [200, {}, staticFixtures["faq.html"]]);
    });

    test("core static page HTML contains the expected nav-pills selector", async function (assert) {
      await visit("/faq");

      assert.dom(".body-page .nav-pills").exists();
    });

    test("shows imprint link on a static page", async function (assert) {
      await visit("/faq");

      assert
        .dom(".nav-item-imprint a[href='/imprint']")
        .exists()
        .doesNotHaveClass("active");
    });

    test("imprint link is marked active on the imprint page", async function (assert) {
      await visit("/imprint");

      assert.dom(".nav-item-imprint a").hasClass("active");
    });

    test("does not inject imprint link on non-static pages", async function (assert) {
      await visit("/");

      assert.dom(".nav-item-imprint").doesNotExist();
    });
  }
);

acceptance(
  "ZLB Imprint | imprint nav item (topic not configured)",
  function (needs) {
    needs.settings({ zlb_imprint_enabled: true, zlb_imprint_topic_id: -1 });
    needs.pretender((server) => {
      server.get("/faq.html", () => [200, {}, staticFixtures["faq.html"]]);
    });

    test("does not show imprint link when no topic is configured", async function (assert) {
      await visit("/faq");

      assert.dom(".nav-item-imprint").doesNotExist();
    });
  }
);

acceptance(
  "ZLB Imprint | imprint nav item (plugin disabled)",
  function (needs) {
    needs.settings({ zlb_imprint_enabled: false, zlb_imprint_topic_id: 42 });
    needs.pretender((server) => {
      server.get("/faq.html", () => [200, {}, staticFixtures["faq.html"]]);
    });

    test("does not show imprint link when plugin is disabled", async function (assert) {
      await visit("/faq");

      assert.dom(".nav-item-imprint").doesNotExist();
    });
  }
);
