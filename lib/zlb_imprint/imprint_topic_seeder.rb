# frozen_string_literal: true

module ZlbImprint
  class ImprintTopicSeeder
    def self.seed
      staff_category = Category.find_by(id: SiteSetting.staff_category_id)

      return unless staff_category.present? || SiteSetting.allow_uncategorized_topics

      post =
        PostCreator.create!(
          Discourse.system_user,
          title: I18n.t("imprint_topic.title"),
          raw: I18n.t("imprint_topic.body"),
          category: staff_category&.id,
          skip_validations: true,
        )

      SiteSetting.zlb_imprint_topic_id = post.topic_id
    end
  end
end
