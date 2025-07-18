module FindworkApi
  class JobsResource < Resource
    def list(search: nil, source: nil, location: nil, remote: nil, employees: nil, employment_type: nil, order_by: nil)
      # TODO: Add pagination (in Collection)
      Collection.from_response(get_request("jobs/",
                                            params: {
                                              search: search,
                                              source: source,
                                              location: location,
                                              remote: remote,
                                              company_num_employees: employees,
                                              employment_type: employment_type,
                                              order_by: order_by
                                            }.compact
                                          ), key: "results", type: Job)
    end

    def find(id)
      Job.new get_request("jobs/#{id}", params: params)
    end
  end
end
