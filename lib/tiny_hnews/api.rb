require "faraday"

module TinyHNews
  class API
    def topstories
      JSON.parse(client.get("topstories.json").body)
    end

    def newstories
      JSON.parse(client.get("newstories.json").body)
    end

    def beststories
      JSON.parse(client.get("beststories.json").body)
    end

    def story(story_id)
      item(story_id)
    end

    def comment(comment_id)
      item(comment_id)
    end

    def item(item_id)
      JSON.parse(client.get("item/#{item_id}.json").body)
    end

    def client
      @client ||=
        Faraday.new(
          url: "https://hacker-news.firebaseio.com/v0",
          headers: { "Content-Type" => "application/json" }
        )
    end

    # Class methods that delegate to instance methods
    class << self
      def topstories
        new.topstories
      end

      def newstories
        new.newstories
      end

      def beststories
        new.beststories
      end

      def story(story_id)
        new.story(story_id)
      end

      def comment(comment_id)
        new.comment(comment_id)
      end

      def item(item_id)
        new.item(item_id)
      end
    end
  end
end
