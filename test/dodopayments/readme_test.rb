# frozen_string_literal: true

require_relative "test_helper"

class Dodopayments::Test::ReadmeTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  ENV_KEY = "DODO_PAYMENTS_API_KEY"

  def before_all
    super
    WebMock.enable!
  end

  def setup
    super
    @env = ENV.fetch(ENV_KEY, nil)
    ENV[ENV_KEY] = "My Bearer Token"
  end

  def teardown
    ENV[ENV_KEY] = @env
    WebMock.reset!
    super
  end

  def after_all
    WebMock.disable!
    super
  end

  # Runs the Ruby samples in the README in one scope, because a sample can use the `page` of an earlier one.
  def test_samples_run
    stub_request(:any, /./).to_return do |request|
      page = request.uri.query_values.to_h.fetch("page_number", 0).to_i
      body = JSON.generate(items: page < 2 ? [{}] : [])
      {status: 200, headers: {"content-type" => "application/json"}, body: body}
    end

    path = File.expand_path("../../README.md", __dir__)
    scope = binding
    output, = capture_io do
      File.read(path).scan(/^```ruby\n(.*?)^```$/m) do |(code)|
        # These samples are a Gemfile line and a Sorbet type.
        next if code.match?(/^gem |\bT\./)
        line = Regexp.last_match.pre_match.count("\n") + 2
        scope.local_variable_set(:dodo_payments, Dodopayments::Client.new)
        scope.eval(code, path, line)
      end
    end

    refute_empty(output)
  end
end
