module HNMCP
  class GetNews
    def self.call
      top_stories = HNMCP::API.get_top_stories
      top_stories.each do |story_id|
        story = HNMCP::API.get_item(story_id)
        next unless story && story["type"] == "story"

        news = HNMCP::News.find_or_initialize_by(hn_id: story["id"])
        news.title = story["title"]
        news.url = story["url"]
        news.score = story["score"]
        news.by = story["by"]
        news.time = Time.at(story["time"]) if story["time"]
        news.save!
      end
    end
  end
end
