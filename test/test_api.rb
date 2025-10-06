# frozen_string_literal: true

require "test_helper"
require "webmock/minitest"

class TestAPI < Minitest::Test
  def setup
    @api = TinyHNews::API.new
  end

  def test_topstories
    stub_request(:get, "https://hacker-news.firebaseio.com/v0/topstories.json")
      .to_return(
        status: 200,
        body: "[1, 2, 3]",
        headers: { "Content-Type" => "application/json" }
      )

    result = @api.topstories

    assert_equal 1, result.first
    assert_equal 3, result.count
  end

  def test_newstories
    stub_request(:get, "https://hacker-news.firebaseio.com/v0/newstories.json")
      .to_return(
        status: 200,
        body: "[4, 5, 6]",
        headers: { "Content-Type" => "application/json" }
      )

    result = @api.newstories

    assert_equal 4, result.first
    assert_equal 3, result.count
  end

  def test_beststories
    stub_request(:get, "https://hacker-news.firebaseio.com/v0/beststories.json")
      .to_return(
        status: 200,
        body: "[7, 8, 9]",
        headers: { "Content-Type" => "application/json" }
      )

    result = @api.beststories

    assert_equal 7, result.first
    assert_equal 3, result.count
  end

  def test_item
    item_id = 12_345

    stub_request(:get, "https://hacker-news.firebaseio.com/v0/item/#{item_id}.json")
      .to_return(
        status: 200,
        body: '{ "descendants": 71, "id": 8863 }',
        headers: { "Content-Type" => "application/json" }
      )

    result = @api.item(item_id)

    assert_equal 8863, result["id"]
    assert_equal 71, result["descendants"]
  end

  def test_comment
    TinyHNews::API.any_instance.expects(:item).with("ID").returns("ITEM").once
    result = @api.comment("ID")
    assert_equal "ITEM", result
  end

  def test_story
    TinyHNews::API.any_instance.expects(:item).with("ID").returns("ITEM").once
    result = @api.story("ID")
    assert_equal "ITEM", result
  end
end
