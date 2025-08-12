# frozen_string_literal: true

require_relative "findwork_api/version"

module FindworkApi
  autoload :Client, "findwork_api/client"
  autoload :Collection, "findwork_api/collection"
  autoload :Error, "findwork_api/error"
  autoload :Object, "findwork_api/object"
  autoload :Resource, "findwork_api/resource"

  autoload :Job, "findwork_api/objects/job"

  autoload :JobsResource, "findwork_api/resources/jobs"
end
