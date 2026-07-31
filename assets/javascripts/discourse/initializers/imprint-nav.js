import { withPluginApi } from "discourse/lib/plugin-api";
import { i18n } from "discourse-i18n";

const STATIC_PAGE_RE = /^\/(about|faq|guidelines|tos|privacy|imprint)(\/|$|\?)/;

export default {
  name: "zlb-imprint-nav",

  initialize() {
    withPluginApi((api) => {
      const siteSettings = api.container.lookup("service:site-settings");
      if (
        !siteSettings.zlb_imprint_enabled ||
        siteSettings.zlb_imprint_topic_id <= 0
      ) {
        return;
      }

      api.onPageChange((url) => {
        if (!STATIC_PAGE_RE.test(url)) {
          return;
        }

        const navPills = document.querySelector(".body-page .nav-pills");
        if (!navPills || navPills.querySelector(".nav-item-imprint")) {
          return;
        }

        const li = document.createElement("li");
        li.className = "nav-item-imprint";

        const a = document.createElement("a");
        a.href = "/imprint";
        a.textContent = i18n("zlb_imprint.nav_label");
        if (url.startsWith("/imprint")) {
          a.className = "active";
        }

        li.appendChild(a);
        navPills.appendChild(li);
      });
    });
  },
};
