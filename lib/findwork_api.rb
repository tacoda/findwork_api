# frozen_string_literal: true

require_relative "findwork_api/version"

module FindworkApi
  autoload :Client, "findwork_api/client"
  autoload :Collection, "findwork_api/collection"
  autoload :Error, "findwork_api/error"
  autoload :Object, "findwork_api/object"

  autoload :Job, "findwork_api/objects/job"
end
