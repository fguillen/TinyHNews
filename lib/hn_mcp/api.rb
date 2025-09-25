module HNMCP
  class API
    def get_top_stories
      client.get("topstories.json").body
    end

    def get_item(item_id)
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
