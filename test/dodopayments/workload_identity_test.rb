# frozen_string_literal: true

require_relative "test_helper"

class DodopaymentsWorkloadIdentityTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  BASE_URL = "http://localhost"
  TOKEN_URL = "http://localhost/workload-identity/token"
  REVOKE_URL = "http://localhost/workload-identity/token/revoke"
  PROBE_URL = "http://localhost/probe"
  IDENTITY_PROVIDER_ID = "wip_test"
  SUBJECT_TOKEN = "subject-token"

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

  def token_response(access_token, expires_in: 3600)
    {
      status: 200,
      body: {
        access_token: access_token,
        issued_token_type: "urn:ietf:params:oauth:token-type:access_token",
        token_type: "Bearer",
        expires_in: expires_in,
        scope: "payments:read"
      }
    }
  end

  def new_client(provider: Dodopayments::WorkloadIdentity.static(SUBJECT_TOKEN))
    Dodopayments::Client.new(
      base_url: BASE_URL,
      workload_identity: {identity_provider_id: IDENTITY_PROVIDER_ID, provider: provider}
    )
  end

  def probe(client) = client.request(method: :get, path: "probe")

  def test_exchange_then_request_uses_access_token
    stub_request(:post, TOKEN_URL).to_return_json(token_response("access-1"))
    stub_request(:get, PROBE_URL).to_return_json(status: 200, body: {})

    assert_equal({}, probe(new_client))

    expected_body = JSON.generate(
      {
        grant_type: "urn:ietf:params:oauth:grant-type:token-exchange",
        subject_token_type: "urn:ietf:params:oauth:token-type:jwt",
        subject_token: SUBJECT_TOKEN,
        identity_provider_id: IDENTITY_PROVIDER_ID
      }
    )
    assert_requested(:post, TOKEN_URL, times: 1) do |req|
      req.body == expected_body && !req.headers.key?("Authorization")
    end
    assert_requested(:get, PROBE_URL, times: 1, headers: {"Authorization" => "Bearer access-1"})
  end

  def test_concurrent_requests_share_one_exchange
    stub_request(:post, TOKEN_URL).to_return_json(token_response("access-1"))
    stub_request(:get, PROBE_URL).to_return_json(status: 200, body: {})

    slow_provider = lambda do |_context|
      _sleep(0.2)
      SUBJECT_TOKEN
    end
    client = new_client(provider: slow_provider)

    results = Array.new(2) { Thread.new { probe(client) } }.map(&:value)

    assert_equal([{}, {}], results)

    assert_requested(:post, TOKEN_URL, times: 1)
    assert_requested(:get, PROBE_URL, times: 2, headers: {"Authorization" => "Bearer access-1"})
  end

  def test_refreshes_only_near_expiry
    stub_request(:post, TOKEN_URL).to_return_json(token_response("access-1", expires_in: 200))
    stub_request(:get, PROBE_URL).to_return_json(status: 200, body: {})

    client = new_client
    probe(client)
    assert_equal({}, probe(client))

    assert_requested(:post, TOKEN_URL, times: 2)

    WebMock.reset!
    stub_request(:post, TOKEN_URL).to_return_json(token_response("access-2", expires_in: 3600))
    stub_request(:get, PROBE_URL).to_return_json(status: 200, body: {})

    client = new_client
    probe(client)
    probe(client)

    assert_requested(:post, TOKEN_URL, times: 1)
    assert_requested(:get, PROBE_URL, times: 2)
  end

  def test_unauthorized_response_exchanges_and_retries_once
    stub_request(:post, TOKEN_URL)
      .to_return_json(token_response("access-1"))
      .then.to_return_json(token_response("access-2"))
    stub_request(:get, PROBE_URL).to_return_json(status: 401, body: {})

    assert_raises(Dodopayments::Errors::AuthenticationError) do
      probe(new_client)
    end

    assert_requested(:post, TOKEN_URL, times: 2)
    assert_requested(:get, PROBE_URL, times: 1, headers: {"Authorization" => "Bearer access-1"})
    assert_requested(:get, PROBE_URL, times: 1, headers: {"Authorization" => "Bearer access-2"})
  end

  def test_unauthorized_retry_keeps_idempotency_key
    stub_request(:post, TOKEN_URL).to_return_json(token_response("access-1"))
    stub_request(:put, PROBE_URL).to_return_json({status: 401, body: {}}, {status: 200, body: {}})

    new_client.request(method: :put, path: "probe")

    keys = []
    assert_requested(:put, PROBE_URL, times: 2) { keys << _1.headers["X-Idempotency-Key"] }
    assert_equal(1, keys.compact.uniq.length)
  end

  def test_bearer_token_and_workload_identity_are_exclusive
    e = assert_raises(ArgumentError) do
      Dodopayments::Client.new(
        base_url: BASE_URL,
        bearer_token: "My Bearer Token",
        workload_identity: {
          identity_provider_id: IDENTITY_PROVIDER_ID,
          provider: Dodopayments::WorkloadIdentity.static(SUBJECT_TOKEN)
        }
      )
    end
    assert_match(/cannot be used together/, e.message)
  end

  def test_exchange_error_raises_status_error
    stub_request(:post, TOKEN_URL).to_return_json(
      status: 403,
      body: {error: "invalid_grant", error_description: "No mapping matches the token"}
    )
    stub_request(:get, PROBE_URL).to_return_json(status: 200, body: {})

    e = assert_raises(Dodopayments::Errors::PermissionDeniedError) do
      probe(new_client)
    end

    assert_match(/invalid_grant/, e.message)
    assert_match(/No mapping matches the token/, e.message)
    assert_requested(:post, TOKEN_URL, times: 1)
    assert_not_requested(:get, PROBE_URL)
  end

  def test_revoke_sends_token_and_clears_cache
    stub_request(:post, TOKEN_URL)
      .to_return_json(token_response("access-1"))
      .then.to_return_json(token_response("access-2"))
    stub_request(:post, REVOKE_URL).to_return(status: 204)
    stub_request(:get, PROBE_URL).to_return_json(status: 200, body: {})

    client = new_client
    probe(client)
    assert_nil(client.workload_identity.revoke)
    probe(client)

    assert_requested(:post, REVOKE_URL, times: 1, headers: {"Authorization" => "Bearer access-1"})
    assert_requested(:post, TOKEN_URL, times: 2)
    assert_requested(:get, PROBE_URL, times: 1, headers: {"Authorization" => "Bearer access-2"})
  end

  def test_vercel_exchanges_for_default_audience
    vercel_url = "https://oidc.vercel.com/~token"
    stub_request(:post, vercel_url).to_return_json(status: 200, body: {token: "vercel-dodo-token", expiry: 1})
    stub_request(:post, TOKEN_URL).to_return_json(token_response("access-1"))
    stub_request(:get, PROBE_URL).to_return_json(status: 200, body: {})

    with_env("VERCEL_OIDC_TOKEN" => "vercel-base-token", "VERCEL_OIDC_TOKEN_FILE" => nil) do
      probe(new_client(provider: Dodopayments::WorkloadIdentity.vercel))
    end

    assert_requested(:post, vercel_url, times: 1, headers: {"Content-Type" => "application/json"}) do |req|
      JSON.parse(req.body) == {"token" => "vercel-base-token", "aud" => BASE_URL}
    end
    assert_requested(:post, TOKEN_URL, times: 1) do |req|
      JSON.parse(req.body)["subject_token"] == "vercel-dodo-token"
    end

    stub_request(:post, vercel_url).to_return(status: 403, body: "denied")
    e = assert_raises(Dodopayments::Errors::Error) do
      with_env("VERCEL_OIDC_TOKEN" => "vercel-base-token", "VERCEL_OIDC_TOKEN_FILE" => nil) do
        Dodopayments::WorkloadIdentity.vercel.call(
          Dodopayments::WorkloadIdentity::Context.new(base_url: URI(BASE_URL), audience: BASE_URL)
        )
      end
    end
    assert_match(/status 403/, e.message)
    refute_match(/vercel-base-token/, e.message)
  end

  def with_env(vars)
    saved = vars.keys.to_h { [_1, ENV[_1]] }
    vars.each { |k, v| ENV[k] = v }
    yield
  ensure
    saved.each { |k, v| ENV[k] = v }
  end
end
