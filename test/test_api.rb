# frozen_string_literal: true

require "test_helper"
require "webmock/minitest"

class TestAPI < Minitest::Test
  def setup
    @api = TiniyHNews::API.new
  end

  def test_get_top_stories
    # stub_request(:get, "https://hacker-news.firebaseio.com/v0/topstories.json")
    #   .to_return(status: 200, body: "[1, 2, 3, 4, 5]", headers: { "Content-Type" => "application/json" })
    WebMock.allow_net_connect!

    result = @api.topstories

    puts ">>> result: #{result}"

    assert_equal "[1, 2, 3, 4, 5]", result
    assert_requested :get, "https://hacker-news.firebaseio.com/v0/topstories.json"
  end

  def test_get_item_handles_non_existent_item
    item_id = 12_345
    expected_response = '{"id": 12345, "title": "Test Story", "url": "https://example.com"}'

    stub_request(:get, "https://hacker-news.firebaseio.com/v0/item/#{item_id}.json")
      .to_return(status: 200, body: expected_response, headers: { "Content-Type" => "application/json" })

    result = @api.get_item(item_id)

    assert_equal expected_response, result
    assert_requested :get, "https://hacker-news.firebaseio.com/v0/item/#{item_id}.json"
  end

  def test_get_item_handles_string_item_id
    item_id = "67890"
    expected_response = '{"id": 67890, "title": "Another Test Story"}'

    stub_request(:get, "https://hacker-news.firebaseio.com/v0/item/#{item_id}.json")
      .to_return(status: 200, body: expected_response, headers: { "Content-Type" => "application/json" })

    result = @api.item(item_id)

    assert_equal expected_response, result
    assert_requested :get, "https://hacker-news.firebaseio.com/v0/item/#{item_id}.json"
  end

  def test_get_item_handles_non_existent_item
    item_id = 99_999_999

    stub_request(:get, "https://hacker-news.firebaseio.com/v0/item/#{item_id}.json")
      .to_return(status: 200, body: "null", headers: { "Content-Type" => "application/json" })

    result = @api.item(item_id)

    assert_equal "null", result
  end

  def test_client_returns_faraday_instance
    client = @api.client

    assert_instance_of Faraday::Connection, client
  end

  def test_client_has_correct_base_url
    client = @api.client

    assert_equal "https://hacker-news.firebaseio.com/v0", client.url_prefix.to_s
  end

  def test_client_has_correct_headers
    client = @api.client

    assert_equal "application/json", client.headers["Content-Type"]
  end

  def test_client_is_memoized
    client1 = @api.client
    client2 = @api.client

    assert_same client1, client2
  end

  def test_multiple_api_instances_have_separate_clients
    api1 = TiniyHNews::API.new
    api2 = TiniyHNews::API.new

    client1 = api1.client
    client2 = api2.client

    refute_same client1, client2
  end
end
