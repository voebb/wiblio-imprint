# frozen_string_literal: true

Discourse::Application.routes.append { get "/imprint" => "static#show", :id => "wiblio-imprint" }
