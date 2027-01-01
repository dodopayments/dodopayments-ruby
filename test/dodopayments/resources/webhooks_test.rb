# frozen_string_literal: true

require_relative "../test_helper"

class Dodopayments::Test::Resources::WebhooksTest < Dodopayments::Test::ResourceTest
  def test_create_required_params
    response = @dodo_payments.webhooks.create(url: "url")

    assert_pattern do
      response => Dodopayments::WebhookDetails
    end

    assert_pattern do
      response => {
        id: String,
        created_at: String,
        description: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[String]),
        updated_at: String,
        url: String,
        disabled: Dodopayments::Internal::Type::Boolean | nil,
        filter_types: ^(Dodopayments::Internal::Type::ArrayOf[String]) | nil,
        rate_limit: Integer | nil
      }
    end
  end

  def test_retrieve
    response = @dodo_payments.webhooks.retrieve("whk_YdWqVEGKmSYKbsIyDxEab")

    assert_pattern do
      response => Dodopayments::WebhookDetails
    end

    assert_pattern do
      response => {
        id: String,
        created_at: String,
        description: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[String]),
        updated_at: String,
        url: String,
        disabled: Dodopayments::Internal::Type::Boolean | nil,
        filter_types: ^(Dodopayments::Internal::Type::ArrayOf[String]) | nil,
        rate_limit: Integer | nil
      }
    end
  end

  def test_update
    response = @dodo_payments.webhooks.update("whk_YdWqVEGKmSYKbsIyDxEab")

    assert_pattern do
      response => Dodopayments::WebhookDetails
    end

    assert_pattern do
      response => {
        id: String,
        created_at: String,
        description: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[String]),
        updated_at: String,
        url: String,
        disabled: Dodopayments::Internal::Type::Boolean | nil,
        filter_types: ^(Dodopayments::Internal::Type::ArrayOf[String]) | nil,
        rate_limit: Integer | nil
      }
    end
  end

  def test_list
    response = @dodo_payments.webhooks.list

    assert_pattern do
      response => Dodopayments::Internal::CursorPagePagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Dodopayments::WebhookDetails
    end

    assert_pattern do
      row => {
        id: String,
        created_at: String,
        description: String,
        metadata: ^(Dodopayments::Internal::Type::HashOf[String]),
        updated_at: String,
        url: String,
        disabled: Dodopayments::Internal::Type::Boolean | nil,
        filter_types: ^(Dodopayments::Internal::Type::ArrayOf[String]) | nil,
        rate_limit: Integer | nil
      }
    end
  end

  def test_delete
    response = @dodo_payments.webhooks.delete("whk_YdWqVEGKmSYKbsIyDxEab")

    assert_pattern do
      response => nil
    end
  end

  def test_retrieve_secret
    response = @dodo_payments.webhooks.retrieve_secret("whk_YdWqVEGKmSYKbsIyDxEab")

    assert_pattern do
      response => Dodopayments::Models::WebhookRetrieveSecretResponse
    end

    assert_pattern do
      response => {
        secret: String
      }
    end
  end

  def test_unsafe_unwrap_unknown_event
    payload = {
      type: "brand.new_event",
      business_id: "bus_1",
      timestamp: "2026-01-02T03:04:05Z",
      data: {id: "obj_1"}
    }
    event = @dodo_payments.webhooks.unsafe_unwrap(payload.to_json)
    assert_instance_of(Dodopayments::Models::UnknownWebhookEvent, event)
    assert_equal(
      ["brand.new_event", "bus_1", Time.utc(2026, 1, 2, 3, 4, 5)],
      [event.type, event.business_id, event.timestamp]
    )
    assert_equal("brand.new_event", event[:type])
    assert_equal(payload, event.to_h)

    [:type, :business_id, :timestamp].each do |name|
      event = @dodo_payments.webhooks.unsafe_unwrap(payload.except(name).to_json)
      assert_nil(event.public_send(name))
      assert_equal({id: "obj_1"}, event[:data])
    end
  end

  def test_unwrap
    key = "whsec_c2VjcmV0Cg=="

    webhook = StandardWebhooks::Webhook.new(key)

    data =
      "{\"business_id\":\"business_id\",\"data\":{\"abandoned_at\":\"2019-12-27T18:11:19.117Z\",\"abandonment_reason\":\"payment_failed\",\"brand_id\":\"brand_id\",\"customer_id\":\"customer_id\",\"payment_id\":\"payment_id\",\"status\":\"abandoned\",\"recovered_payment_id\":\"recovered_payment_id\"},\"timestamp\":\"2019-12-27T18:11:19.117Z\",\"type\":\"abandoned_checkout.detected\"}"
    message_id = "1"
    timestamp = Time.now.to_i.to_s
    signature = webhook.sign(message_id, timestamp, data)
    headers =
      {"webhook-id" => message_id, "webhook-timestamp" => timestamp, "webhook-signature" => signature}

    @dodo_payments.webhooks.unwrap(data, headers: headers, key: key)

    bad_headers = [
      headers.merge("webhook-id" => "bad"),
      headers.merge("webhook-timestamp" => "0"),
      headers.merge("webhook-signature" => webhook.sign(message_id, timestamp, "xxx"))
    ]
    bad_headers.each do |bad_header|
      assert_raises(StandardWebhooks::WebhookVerificationError) do
        @dodo_payments.webhooks.unwrap(data, headers: bad_header, key: key)
      end
    end
  end

  def test_unwrap_without_headers
    data =
      "{\"business_id\":\"business_id\",\"data\":{\"abandoned_at\":\"2019-12-27T18:11:19.117Z\",\"abandonment_reason\":\"payment_failed\",\"brand_id\":\"brand_id\",\"customer_id\":\"customer_id\",\"payment_id\":\"payment_id\",\"status\":\"abandoned\",\"recovered_payment_id\":\"recovered_payment_id\"},\"timestamp\":\"2019-12-27T18:11:19.117Z\",\"type\":\"abandoned_checkout.detected\"}"

    assert_raises(ArgumentError) do
      @dodo_payments.webhooks.unwrap(data, headers: nil, key: "whsec_c2VjcmV0Cg==")
    end
  end

  def test_unwrap_with_empty_headers
    data =
      "{\"business_id\":\"business_id\",\"data\":{\"abandoned_at\":\"2019-12-27T18:11:19.117Z\",\"abandonment_reason\":\"payment_failed\",\"brand_id\":\"brand_id\",\"customer_id\":\"customer_id\",\"payment_id\":\"payment_id\",\"status\":\"abandoned\",\"recovered_payment_id\":\"recovered_payment_id\"},\"timestamp\":\"2019-12-27T18:11:19.117Z\",\"type\":\"abandoned_checkout.detected\"}"

    assert_raises(StandardWebhooks::WebhookVerificationError) do
      @dodo_payments.webhooks.unwrap(data, headers: {}, key: "whsec_c2VjcmV0Cg==")
    end
  end

  def test_unwrap_without_key
    key = "whsec_c2VjcmV0Cg=="

    webhook = StandardWebhooks::Webhook.new(key)

    data =
      "{\"business_id\":\"business_id\",\"data\":{\"abandoned_at\":\"2019-12-27T18:11:19.117Z\",\"abandonment_reason\":\"payment_failed\",\"brand_id\":\"brand_id\",\"customer_id\":\"customer_id\",\"payment_id\":\"payment_id\",\"status\":\"abandoned\",\"recovered_payment_id\":\"recovered_payment_id\"},\"timestamp\":\"2019-12-27T18:11:19.117Z\",\"type\":\"abandoned_checkout.detected\"}"
    message_id = "1"
    timestamp = Time.now.to_i.to_s
    signature = webhook.sign(message_id, timestamp, data)
    headers =
      {"webhook-id" => message_id, "webhook-timestamp" => timestamp, "webhook-signature" => signature}

    assert_raises(ArgumentError) do
      @dodo_payments.webhooks.unwrap(data, headers: headers, key: nil)
    end
  end

  def test_unwrap_with_empty_key
    key = "whsec_c2VjcmV0Cg=="

    webhook = StandardWebhooks::Webhook.new(key)

    data =
      "{\"business_id\":\"business_id\",\"data\":{\"abandoned_at\":\"2019-12-27T18:11:19.117Z\",\"abandonment_reason\":\"payment_failed\",\"brand_id\":\"brand_id\",\"customer_id\":\"customer_id\",\"payment_id\":\"payment_id\",\"status\":\"abandoned\",\"recovered_payment_id\":\"recovered_payment_id\"},\"timestamp\":\"2019-12-27T18:11:19.117Z\",\"type\":\"abandoned_checkout.detected\"}"
    message_id = "1"
    timestamp = Time.now.to_i.to_s
    signature = webhook.sign(message_id, timestamp, data)
    headers =
      {"webhook-id" => message_id, "webhook-timestamp" => timestamp, "webhook-signature" => signature}

    ["", "whsec_"].each do |empty_key|
      assert_raises(ArgumentError) do
        @dodo_payments.webhooks.unwrap(data, headers: headers, key: empty_key)
      end
    end
  end

  # Read when the class loads: a test can run in a fiber scheduler, and some versions of io-event cannot read a file there.
  VECTORS = JSON.parse(File.read("#{__dir__}/../webhook-vectors.json"), symbolize_names: true)

  def test_unwrap_vectors
    key = VECTORS.fetch(:key)
    webhook = StandardWebhooks::Webhook.new(key)

    VECTORS.fetch(:cases).each do |vector|
      data = vector.fetch(:payload, VECTORS.fetch(:payload))
      timestamp = (Time.now.to_i + vector.fetch(:timestamp_offset_seconds)).to_s
      values = {
        "{timestamp}" => timestamp,
        "{signature}" => webhook.sign("msg_1", timestamp, data),
        "{wrong_signature}" => webhook.sign("msg_1", timestamp, "other")
      }

      lines = vector.fetch(:headers).map { |name, value| [name, value.gsub(/\{\w+\}/, values)] }

      header_containers(lines).each do |headers|
        if vector.fetch(:valid)
          event = @dodo_payments.webhooks.unwrap(data, headers: headers, key: key)
          assert_equal(JSON.parse(data).fetch("type"), event[:type].to_s, vector.fetch(:name))
          assert_equal(vector.fetch(:known_event, true), !event.is_a?(Dodopayments::Models::UnknownWebhookEvent), vector.fetch(:name))
        else
          assert_raises(StandardWebhooks::WebhookVerificationError, vector.fetch(:name)) do
            @dodo_payments.webhooks.unwrap(data, headers: headers, key: key)
          end
        end
      end
    end
  end

  def test_unwrap_long_signature_header
    key = "whsec_c2VjcmV0Cg=="

    webhook = StandardWebhooks::Webhook.new(key)

    data =
      "{\"business_id\":\"business_id\",\"data\":{\"abandoned_at\":\"2019-12-27T18:11:19.117Z\",\"abandonment_reason\":\"payment_failed\",\"brand_id\":\"brand_id\",\"customer_id\":\"customer_id\",\"payment_id\":\"payment_id\",\"status\":\"abandoned\",\"recovered_payment_id\":\"recovered_payment_id\"},\"timestamp\":\"2019-12-27T18:11:19.117Z\",\"type\":\"abandoned_checkout.detected\"}"
    message_id = "1"
    timestamp = Time.now.to_i.to_s
    signature = webhook.sign(message_id, timestamp, data)
    headers =
      {"webhook-id" => message_id, "webhook-timestamp" => timestamp, "webhook-signature" => signature}

    headers["webhook-signature"] = "x#{' ' * 200_000}x,#{signature}"
    start = Process.clock_gettime(Process::CLOCK_THREAD_CPUTIME_ID)

    @dodo_payments.webhooks.unwrap(data, headers: headers, key: key)

    # Linear time takes a few milliseconds.
    assert_operator(Process.clock_gettime(Process::CLOCK_THREAD_CPUTIME_ID) - start, :<, 5)
  end

  # @api private
  #
  # @param lines [Array<Array(String, String)>]
  #
  # @return [Array<Object>]
  private def header_containers(lines)
    lists = lines.group_by(&:first).transform_values { |found| found.map(&:last) }
    strings = lists.transform_values { _1.join(", ") }
    rack_env = strings.transform_keys { "HTTP_#{_1.upcase.tr('-', '_')}" }
    header_object = Net::HTTP::Post.new("/")
    lines.each { |name, value| header_object.add_field(name, value) }
    only_lookup = ->(name) { header_object[name] }

    [lists, strings, {"rack.input" => StringIO.new, **rack_env}, header_object, only_lookup]
  end
end
