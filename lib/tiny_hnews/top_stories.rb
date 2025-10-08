module TinyHNews
  class TopStories
    attr_reader :stories

    def initialize(
      number_of_stories: 10,
      comments_depth: 2,
      comments_limit: 20
    )
      @number_of_stories = number_of_stories
      @comments_depth = comments_depth
      @comments_limit = comments_limit
      @stories = []
    end

    def fetch
      top_stories = TinyHNews::API.topstories.first(@number_of_stories)

      @stories =
        top_stories.map do |story_id|
          TinyHNews::Story.new(
            id: story_id,
            comments_depth: @comments_depth,
            comments_limit: @comments_limit
          ).wrap
        end

      self
    end
  end
end
