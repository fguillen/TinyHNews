module TinyHNews
  class TopStories
    def initialize(number_of_stories: 10)
      @number_of_stories = number_of_stories
      @stories = []
    end

    def fetch
      top_stories = TinyHNews::API.topstories.first(@number_of_stories)

      @stories =
        top_stories.map do |story_id|
          TinyHNews::Story.new(story_id).wrap
        end
    end
  end
end
