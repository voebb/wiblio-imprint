# frozen_string_literal: true

ZlbImprint::Engine.routes.draw do
  get "/examples" => "examples#index"
  # define routes here
end

Discourse::Application.routes.draw { mount ::ZlbImprint::Engine, at: "zlb-imprint" }
