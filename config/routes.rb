# frozen_string_literal: true

ZlbImprint::Engine.routes.draw do
  # get "/examples" => "examples#index"
end

Discourse::Application.routes.draw { mount ::ZlbImprint::Engine, at: "zlb-imprint" }

Discourse::Application.routes.append { get "/imprint" => "static#show", :id => "zlb-imprint" }
