# frozen_string_literal: true

require_relative "test_helper"

class DodopaymentsTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
  end

  def setup
    super
    Thread.current.thread_variable_set(:mock_sleep, [])
  end

  def teardown
    Thread.current.thread_variable_set(:mock_sleep, nil)
    WebMock.reset!
    super
  end

  def after_all
    WebMock.disable!
    super
  end

  def test_raises_on_unknown_environment
    e = assert_raises(ArgumentError) do
      Dodopayments::Client.new(environment: "wrong")
    end
    assert_match(/environment must be one of/, e.message)
  end

  def test_raises_on_missing_non_nullable_opts
    e = assert_raises(ArgumentError) do
      Dodopayments::Client.new
    end
    assert_match(/is required/, e.message)
  end

  def test_client_default_request_default_retry_attempts
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(product_cart: [{product_id: "product_id", quantity: 0}])
    end

    assert_requested(:any, /./, times: 3)
  end

  def test_client_given_request_default_retry_attempts
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments =
      Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token", max_retries: 3)

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(product_cart: [{product_id: "product_id", quantity: 0}])
    end

    assert_requested(:any, /./, times: 4)
  end

  def test_client_default_request_given_retry_attempts
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {max_retries: 3}
      )
    end

    assert_requested(:any, /./, times: 4)
  end

  def test_client_given_request_given_retry_attempts
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments =
      Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token", max_retries: 3)

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {max_retries: 4}
      )
    end

    assert_requested(:any, /./, times: 5)
  end

  def test_client_retry_after_seconds
    stub_request(:post, "http://localhost/checkouts").to_return_json(
      status: 500,
      headers: {"retry-after" => "1.3"},
      body: {}
    )

    dodo_payments =
      Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token", max_retries: 1)

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(product_cart: [{product_id: "product_id", quantity: 0}])
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(1.3, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_client_retry_after_date
    time_now = Time.now

    stub_request(:post, "http://localhost/checkouts").to_return_json(
      status: 500,
      headers: {"retry-after" => (time_now + 10).httpdate},
      body: {}
    )

    dodo_payments =
      Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token", max_retries: 1)

    Thread.current.thread_variable_set(:time_now, time_now)
    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(product_cart: [{product_id: "product_id", quantity: 0}])
    end
    Thread.current.thread_variable_set(:time_now, nil)

    assert_requested(:any, /./, times: 2)
    assert_in_delta(10, Thread.current.thread_variable_get(:mock_sleep).last, 1.0)
  end

  def test_client_retry_after_ms
    stub_request(:post, "http://localhost/checkouts").to_return_json(
      status: 500,
      headers: {"retry-after-ms" => "1300"},
      body: {}
    )

    dodo_payments =
      Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token", max_retries: 1)

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(product_cart: [{product_id: "product_id", quantity: 0}])
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(1.3, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_retry_count_header
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(product_cart: [{product_id: "product_id", quantity: 0}])
    end

    3.times do
      assert_requested(:any, /./, headers: {"x-stainless-retry-count" => _1})
    end
  end

  def test_omit_retry_count_header
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {extra_headers: {"x-stainless-retry-count" => nil}}
      )
    end

    assert_requested(:any, /./, times: 3) do
      refute_includes(_1.headers.keys.map(&:downcase), "x-stainless-retry-count")
    end
  end

  def test_overwrite_retry_count_header
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {extra_headers: {"x-stainless-retry-count" => "42"}}
      )
    end

    assert_requested(:any, /./, headers: {"x-stainless-retry-count" => "42"}, times: 3)
  end

  def test_client_redirect_307
    stub_request(:post, "http://localhost/checkouts").to_return_json(
      status: 307,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:any, "http://localhost/redirected").to_return(
      status: 307,
      headers: {"location" => "/redirected"}
    )

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::APIConnectionError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {extra_headers: {}}
      )
    end

    recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first

    assert_requested(:any, "http://localhost/redirected", times: Dodopayments::Client::MAX_REDIRECTS) do
      assert_equal(recorded.method, _1.method)
      assert_equal(recorded.body, _1.body)
      assert_equal(
        recorded.headers.transform_keys(&:downcase)["content-type"],
        _1.headers.transform_keys(&:downcase)["content-type"]
      )
    end
  end

  def test_client_redirect_303
    stub_request(:post, "http://localhost/checkouts").to_return_json(
      status: 303,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:get, "http://localhost/redirected").to_return(
      status: 303,
      headers: {"location" => "/redirected"}
    )

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::APIConnectionError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {extra_headers: {}}
      )
    end

    assert_requested(:get, "http://localhost/redirected", times: Dodopayments::Client::MAX_REDIRECTS) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "content-type")
      assert_nil(_1.body)
    end
  end

  def test_client_redirect_auth_keep_same_origin
    stub_request(:post, "http://localhost/checkouts").to_return_json(
      status: 307,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:any, "http://localhost/redirected").to_return(
      status: 307,
      headers: {"location" => "/redirected"}
    )

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::APIConnectionError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {extra_headers: {"authorization" => "Bearer xyz"}}
      )
    end

    recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first
    auth_header = recorded.headers.transform_keys(&:downcase).fetch("authorization")

    assert_equal("Bearer xyz", auth_header)
    assert_requested(:any, "http://localhost/redirected", times: Dodopayments::Client::MAX_REDIRECTS) do
      auth_header = _1.headers.transform_keys(&:downcase).fetch("authorization")
      assert_equal("Bearer xyz", auth_header)
    end
  end

  def test_client_redirect_auth_strip_cross_origin
    stub_request(:post, "http://localhost/checkouts").to_return_json(
      status: 307,
      headers: {"location" => "https://example.com/redirected"},
      body: {}
    )
    stub_request(:any, "https://example.com/redirected").to_return(
      status: 307,
      headers: {"location" => "https://example.com/redirected"}
    )

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::APIConnectionError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {extra_headers: {"authorization" => "Bearer xyz"}}
      )
    end

    assert_requested(:any, "https://example.com/redirected", times: Dodopayments::Client::MAX_REDIRECTS) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "authorization")
    end
  end

  def test_client_default_idempotency_key_on_writes
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {max_retries: 1}
      )
    end

    headers = []
    assert_requested(:any, /./, times: 2) do
      header = _1.headers.transform_keys(&:downcase).fetch("x-idempotency-key")
      headers << header
      refute_empty(header)
    end

    assert_equal(*headers)
  end

  def test_request_option_idempotency_key_on_writes
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 500, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    assert_raises(Dodopayments::Errors::InternalServerError) do
      dodo_payments.checkout_sessions.create(
        product_cart: [{product_id: "product_id", quantity: 0}],
        request_options: {max_retries: 1, idempotency_key: "user-supplied-key"}
      )
    end

    assert_requested(
      :any,
      /./,
      headers: {"x-idempotency-key" => "user-supplied-key"},
      times: 2
    )
  end

  def test_idempotency_key_on_every_write
    stub_request(:any, "http://localhost/things").to_return_json(status: 200, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    [:post, :put, :patch, :delete, :get].each { dodo_payments.request(method: _1, path: "things") }

    keys = {}
    assert_requested(:any, "http://localhost/things", times: 5) do |req|
      keys[req.method] = req.headers.transform_keys(&:downcase)["x-idempotency-key"]
      true
    end

    assert_nil(keys.delete(:get))
    assert_equal(4, keys.values.compact.uniq.length)
  end

  def test_default_headers
    stub_request(:post, "http://localhost/checkouts").to_return_json(status: 200, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    dodo_payments.checkout_sessions.create(product_cart: [{product_id: "product_id", quantity: 0}])

    assert_requested(:any, /./) do |req|
      headers = req.headers.transform_keys(&:downcase)
      expected = req.body.nil? ? ["accept"] : %w[accept content-type]
      headers.fetch_values(*expected).each { refute_empty(_1) }
    end
  end

  def test_path_parameter_must_name_a_segment
    stub_request(:any, "http://localhost/things").to_return_json(status: 200, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    [nil, "", ".", ".."].each do |value|
      assert_raises(ArgumentError) { dodo_payments.request(method: :get, path: ["things/%1$s", value]) }
    end

    assert_not_requested(:any, /./)
  end

  def test_error_code
    stub_request(:any, "http://localhost/things").to_return_json(status: 404, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    {
      '{"code":"NOT_FOUND","message":"no such product"}' => "NOT_FOUND",
      '{"error":"Unauthorized"}' => nil,
      '{"code":404}' => nil,
      '{"code":null}' => nil,
      '["code"]' => nil,
      '"code"' => nil,
      "Not found" => nil,
      "" => nil
    }.each do |body, code|
      stub_request(:get, "http://localhost/things").to_return(
        status: 404,
        body: body,
        headers: {"content-type" => "application/json"}
      )
      error = assert_raises(Dodopayments::Errors::APIStatusError) { dodo_payments.request(method: :get, path: "things") }
      code.nil? ? assert_nil(error.code, body) : assert_equal(code, error.code)
    end
  end

  def test_auto_paging_each_without_a_block
    stub_request(:any, "http://localhost/things").to_return_json(status: 200, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    stub_request(:get, %r{\Ahttp://localhost/payments}).to_return_json(
      {status: 200, body: {items: [{}, {}]}},
      {status: 200, body: {items: [{}]}},
      {status: 200, body: {items: []}}
    )

    page = dodo_payments.payments.list
    items = page.auto_paging_each
    assert_kind_of(Enumerator, items)
    assert_equal(2, items.first(2).length)
    assert_requested(:any, /./, times: 1)
    assert_equal(3, items.count)
    assert_requested(:any, /./, times: 3)
  end

  def test_timeout_nil_has_no_deadline
    server = TCPServer.new("127.0.0.1", 0)
    thread = Thread.new do
      2.times do
        socket = server.accept
        socket.gets("\r\n\r\n")
        socket.write("HTTP/1.1 200 OK\r\ncontent-type: application/json\r\ncontent-length: 2\r\nconnection: close\r\n\r\n{}")
        socket.close
      end
    end
    WebMock.allow_net_connect!

    options =
      {base_url: "http://127.0.0.1:#{server.addr[1]}", bearer_token: "My Bearer Token", max_retries: 0}

    for_client = Dodopayments::Client.new(**options, timeout: nil)
    for_request = Dodopayments::Client.new(**options)

    assert_equal({}, for_client.request(method: :get, path: "things"))
    assert_equal({}, for_request.request(method: :get, path: "things", options: {timeout: nil}))
  ensure
    WebMock.disable_net_connect!
    thread&.kill
    server&.close
  end

  def test_retry_delay
    stub_request(:any, "http://localhost/things").to_return_json(status: 200, body: {})

    dodo_payments = Dodopayments::Client.new(base_url: "http://localhost", bearer_token: "My Bearer Token")

    {
      {"retry-after" => "0"} => 0,
      {"retry-after" => "60"} => 60,
      {"retry-after-ms" => "1500"} => 1.5
    }.each do |headers, delay|
      assert_equal(delay, dodo_payments.send(:retry_delay, headers, retry_count: 0))
    end

    past, later = [-5, 3600].map { (Time.now + _1).httpdate }
    ignored = [nil, "-1", "61", "soon", past, later].map { {"retry-after" => _1} }
    ignored += ["-1", "60001", "soon"].map { {"retry-after-ms" => _1} }

    ignored.product([0, 1, 2, 3, 9]).each do |headers, retry_count|
      max = [dodo_payments.initial_retry_delay * (2**retry_count), dodo_payments.max_retry_delay].min
      assert_includes((max * 0.75)..max, dodo_payments.send(:retry_delay, headers, retry_count: retry_count))
    end
  end
end
