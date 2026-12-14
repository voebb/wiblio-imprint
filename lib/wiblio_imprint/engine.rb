# frozen_string_literal: true

module ::WiblioImprint
  class Engine < ::Rails::Engine
    engine_name PLUGIN_NAME
    isolate_namespace WiblioImprint
    config.autoload_paths << File.join(config.root, "lib")
    scheduled_job_dir = "#{config.root}/app/jobs/scheduled"
    onceoff_job_dir = "#{config.root}/app/jobs/onceoff"
    config.to_prepare do
      Rails.autoloaders.main.eager_load_dir(scheduled_job_dir) if Dir.exist?(scheduled_job_dir)
      Rails.autoloaders.main.eager_load_dir(onceoff_job_dir) if Dir.exist?(onceoff_job_dir)
    end
  end
end
