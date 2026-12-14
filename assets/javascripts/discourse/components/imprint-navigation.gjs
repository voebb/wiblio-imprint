import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { action } from "@ember/object";
import didInsert from "@ember/render-modifiers/modifiers/did-insert";
import { LinkTo } from "@ember/routing";
import { i18n } from "discourse-i18n";

export default class ImprintNavigation extends Component {
  @tracked navigation;

  @action
  findNavigation(element) {
    // Core provides a page outlet but no outlet inside its navigation list.
    this.navigation = element
      .closest(".body-page")
      ?.querySelector(".nav-pills");
  }

  <template>
    <span hidden {{didInsert this.findNavigation}}></span>
    {{#if this.navigation}}
      {{#in-element this.navigation insertBefore=null}}
        <li class="w-imprint-nav">
          <LinkTo @route="imprint">{{i18n "wiblio_imprint.nav_label"}}</LinkTo>
        </li>
      {{/in-element}}
    {{/if}}
  </template>
}
