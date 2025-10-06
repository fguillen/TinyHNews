require "faraday"

module TinyHNews
  class API
    def topstories
      log("Fetching top stories")
      JSON.parse(client.get("topstories.json").body)
    end

    def newstories
      log("Fetching new stories")
      JSON.parse(client.get("newstories.json").body)
    end

    def beststories
      log("Fetching best stories")
      JSON.parse(client.get("beststories.json").body)
    end

    def story(story_id)
      log("Fetching story #{story_id}")
      item(story_id)
    end

    def comment(comment_id)
      log("Fetching comment #{comment_id}")
      item(comment_id)
    end

    def item(item_id)
      log("Fetching item #{item_id}")
      JSON.parse(client.get("item/#{item_id}.json").body)
    end

    private

    def client
      @client ||=
        Faraday.new(
          url: "https://hacker-news.firebaseio.com/v0",
          headers: { "Content-Type" => "application/json" }
        )
    end

    def log(message)
      puts "[TinyHNews::API] #{message}"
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
