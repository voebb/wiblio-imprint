import StaticPage from "discourse/models/static-page";
import DiscourseRoute from "discourse/routes/discourse";
import { i18n } from "discourse-i18n";

export default class ImprintRoute extends DiscourseRoute {
  templateName = "faq";

  model() {
    return StaticPage.find("imprint");
  }

  titleToken() {
    return i18n("wiblio_imprint.nav_label");
  }
}
