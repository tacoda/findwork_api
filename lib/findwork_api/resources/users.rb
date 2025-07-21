module FindworkApi
  class UsersResource < Resource
    def list(**params)
      Collection.from_response get_request("users/", params: params), key: "users", type: User
    end

    def create(**attributes)
      User.new post_request("users/", body: attributes).body.dig("user")
    end

    def retrieve(user_id:)
      # If the label is unique, then we can infer the class from it
      # For small concepts that we don't want an object for, we can just use Object.new instead
      User.new get_request("users/#{user_id}").body.dig("user")
    end

    def update(user_id:, **attributes)
      patch_request("users/#{user_id}", body: attributes)
      true # returning boolean instead of object because of a 204 no content response
    end

    def delete(user_id:)
      delete_request("users/#{user_id}")
      true # for the same 204 reason as above
    end
  end
end
