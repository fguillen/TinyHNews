module TinyHNews
  class News
    def self.call
      top_stories = TinyHNews::API.topstories
      top_stories.each do |story_id|
        story = TinyHNews::API.story(story_id)
        next unless story && story["type"] == "story"

        wrap_story(story_id)
      end
    end

    def self.wrap_story(story_id)
      story = TinyHNews::API.story(story_id)
      return nil unless story && story["type"] == "story"

      news = TinyHNews::News.find_or_initialize_by(hn_id: story["id"])
      news.title = story["title"]
      news.url = story["url"]
      news.score = story["score"]
      news.by = story["by"]
      news.time = Time.at(story["time"]) if story["time"]
      news.save!
      news
    end
  end
end
