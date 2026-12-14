import { apiInitializer } from "discourse/lib/api";
import ImprintNavigation from "../components/imprint-navigation.gjs";

export default apiInitializer((api) => {
  const settings = api.container.lookup("service:site-settings");
  if (settings.wiblio_imprint_enabled && settings.wiblio_imprint_topic_id > 0) {
    api.renderInOutlet("below-static", ImprintNavigation);
    api.renderInOutlet("about-after-description", ImprintNavigation);
  }
});
