import { click, currentURL, visit } from "@ember/test-helpers";
import { test } from "qunit";
import staticFixtures from "discourse/tests/fixtures/static-fixtures";
import { acceptance } from "discourse/tests/helpers/qunit-helpers";

const link = ".body-page .nav-pills a[href='/imprint']";

function stubPages(needs) {
  needs.pretender((server) => {
    for (const page of ["faq", "guidelines", "privacy"]) {
      server.get(`/${page}.html`, () => [
        200,
        {},
        staticFixtures[`${page}.html`],
      ]);
    }
    server.get("/imprint.html", () => [200, {}, staticFixtures["faq.html"]]);
  });
}

acceptance("Wiblio Imprint | navigation", function (needs) {
  needs.settings({ wiblio_imprint_enabled: true, wiblio_imprint_topic_id: 42 });
  stubPages(needs);

  test("opens the imprint from the guidelines", async function (assert) {
    await visit("/guidelines");
    assert
      .dom(link)
      .exists({ count: 1 }, "shows one link")
      .doesNotHaveClass("active", "starts inactive");
    await click(link);
    assert.strictEqual(currentURL(), "/imprint", "keeps the existing URL");
    assert.dom(link).hasClass("active", "marks the current page");
    assert
      .dom(document.body)
      .hasClass("static-imprint", "keeps the theme styling");
  });

  test("does not duplicate links during navigation", async function (assert) {
    await visit("/imprint");
    await visit("/privacy");
    assert
      .dom(link)
      .exists({ count: 1 }, "one link on privacy")
      .doesNotHaveClass("active", "deactivates after leaving");
    await visit("/imprint");
    assert.dom(link).exists({ count: 1 }, "one link on return");
  });

  test("leaves other pages alone", async function (assert) {
    await visit("/");
    assert
      .dom(".w-imprint-nav")
      .doesNotExist("no static navigation on the homepage");
  });
});

for (const [scenario, enabled, topicId] of [
  ["missing topic", true, -1],
  ["disabled", false, 42],
]) {
  acceptance(`Wiblio Imprint | ${scenario}`, function (needs) {
    needs.settings({
      wiblio_imprint_enabled: enabled,
      wiblio_imprint_topic_id: topicId,
    });
    stubPages(needs);

    test("omits the imprint link", async function (assert) {
      await visit("/faq");
      assert.dom(".body-page .nav-pills").exists("the core navigation renders");
      assert.dom(link).doesNotExist("the imprint is unavailable");
    });
  });
}
