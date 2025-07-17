module FindworkApi
  class Collection
    attr_reader :count, :next_page, :previous_page, :data

    def self.from_response(response, key:, type:)
      body = response.body
      # Nested values can be appended as additional arguments to dig
      new(
        count: body.dig("count"),
        next_page: body.dig("next"),
        previous_page: body.dig("previous"),
        data: body[key].map { |attrs| type.new(attrs) }
      )
    end

    def initialize(count:, next_page:, previous_page:, data:)
      @count = count
      @next_page = next_page.nil? ? nil : next_page
      @previous_page = previous_page.nil? ? nil : previous_page
      @data = data
    end
  end
end

