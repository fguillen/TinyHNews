require "faraday"

module HNMCP
  class API
    def topstories
      client.get("topstories.json").body
    end

    def newstories
      client.get("newstories.json").body
    end

    def beststories
      client.get("beststories.json").body
    end

    def story(story_id)
      item(story_id)
    end

    def comment(comment_id)
      item(comment_id)
    end

    def item(item_id)
      client.get("item/#{item_id}.json").body
    end

    def client
      @client ||=
        Faraday.new(
          url: "https://hacker-news.firebaseio.com/v0",
          headers: { "Content-Type" => "application/json" }
        )
    end
  end
end
