require "test_helper"

class TestTopStories < Minitest::Test
  def test_fetch_stories
    TinyHNews::API.expects(:topstories).returns((1..20).to_a)
    TinyHNews::Story.any_instance.expects(:wrap).returns("WRAPPED_STORY").times(5)

    top_stories = TinyHNews::TopStories.new(number_of_stories: 5)
    top_stories.fetch

    assert_equal 5, top_stories.stories.length
    assert_equal ["WRAPPED_STORY"] * 5, top_stories.stories
  end
end
