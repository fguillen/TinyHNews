require "test_helper"

class TestStory < Minitest::Test
  def setup
    @story_id = 40_896_473
    @story_data = {
      "by" => "ocwt",
      "descendants" => 142,
      "id" => 40_896_473,
      "kids" => [40_896_687, 40_896_961],
      "score" => 234,
      "time" => 1_718_831_445,
      "title" => "Hacker News API Test Story",
      "type" => "story",
      "url" => "https://example.com/test-story"
    }

    @comment_data = {
      "by" => "commenter1",
      "id" => 40_896_687,
      "parent" => 40_896_473,
      "text" => "This is a test comment 1",
      "time" => 1_718_831_500,
      "type" => "comment",
      "kids" => [40_896_744]
    }

    @nested_comment_data = {
      "by" => "commenter2",
      "id" => 40_896_744,
      "parent" => 40_896_687,
      "text" => "This is a nested comment",
      "time" => 1_718_831_600,
      "type" => "comment",
      "kids" => []
    }

    @child_comment_data = {
      "by" => "commenter3",
      "id" => 40_896_961,
      "parent" => 40_896_744,
      "text" => "This is a test comment 2",
      "time" => 1_718_831_700,
      "type" => "comment"
    }
  end

  def test_story_initialization
    story = TiniyHNews::Story.new(@story_id)
    assert_equal @story_id, story.id
    assert_nil story.by
    assert_nil story.title
    assert_nil story.url
  end

  def test_wrap_method_fetches_and_processes_story
    # Mock API responses
    TiniyHNews::API.expects(:story).with(@story_id).returns(@story_data)
    TiniyHNews::API.expects(:comment).with(40_896_687).returns(@comment_data)
    TiniyHNews::API.expects(:comment).with(40_896_744).returns(@nested_comment_data)
    TiniyHNews::API.expects(:comment).with(40_896_961).returns(@child_comment_data)
    TiniyHNews::Scraper.expects(:to_markdown).with("https://example.com/test-story").returns("# Test Content\n\nThis is scraped content.")

    story = TiniyHNews::Story.new(@story_id)
    story.wrap

    assert_equal "ocwt", story.by
    assert_equal 142, story.descendants
    assert_equal [40_896_687, 40_896_961], story.kids
    assert_equal 234, story.score
    assert_equal 1_718_831_445, story.time
    assert_equal "Hacker News API Test Story", story.title
    assert_equal "story", story.type
    assert_equal "https://example.com/test-story", story.url
    assert_equal "# Test Content\n\nThis is scraped content.", story.content

    puts ">>> story.comments: #{story.comments.inspect}"

    assert_equal 3, story.comments.size
    assert_includes story.comments, "This is a test comment 1"
    assert_includes story.comments, "This is a nested comment"
    assert_includes story.comments, "This is a test comment 2"
  end
end
