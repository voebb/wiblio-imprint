# frozen_string_literal: true

module Jobs
  class SeedImprintTopic < ::Jobs::Onceoff
    def execute_onceoff(args)
      ZlbImprint::ImprintTopicSeeder.seed
    end
  end
end
