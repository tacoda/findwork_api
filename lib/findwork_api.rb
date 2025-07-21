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

  # Users are for demo purposes only for a full crud implementation
  # Findwork does not have users, nor any full crud endpoints, so this is just used as an example implementation
  autoload :User, "findwork_api/objects/user"
  autoload :UsersResource, "findwork_api/resources/users"
end
