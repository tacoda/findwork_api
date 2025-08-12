# FindworkApi

Access the Findwork API with this rubygem.

## Installation

Install the gem and add to the application's Gemfile by executing:

```bash
bundle add findwork_api
```

If bundler is not being used to manage dependencies, install the gem by executing:

```bash
gem install findwork_api
```

## Usage

```sh
export FINDWORK_API_KEY="your-api-key"
```

```ruby
client = FindworkApi::Client.new(api_key: ENV["FINDWORK_API_KEY"])
jobs = client.jobs.list
jobs.first.name
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/tacoda/findwork_api.
