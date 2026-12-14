# frozen_string_literal: true

module Jobs
  class SeedWiblioImprintTopic < ::Jobs::Onceoff
    def execute_onceoff(args)
      WiblioImprint::ImprintTopicSeeder.seed
    end
  end
end
