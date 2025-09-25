module HNMCP
  class Story
    attr_reader :id, :by, :descendants, :kids, :score, :time, :title, :type, :url

    def initialize(id)
      @id = id
    end

    def wrap
      fetch
      scrap
      fetch_comments
    end

    private

    def fetch
      response = HNMCP::API.story(@id)
      @by = response["by"]
      @descendants = response["descendants"]
      @kids = response["kids"]
      @score = response["score"]
      @time = response["time"]
      @title = response["title"]
      @type = response["type"]
      @url = response["url"]
    end

    def scrap
      @content = HNMCP::Scraper.to_markdown(@url)
    end

    def fetch_comments
      return [] unless @kids

      @comments = comments(comment_ids: @kids)
    end

    def comments(comment_ids:, aggregated_comments: [], limit: 100)
      comment_ids.each do |comment_id|
        break if aggregated_comments.size >= limit

        comment = HNMCP::API.story(comment_id)

        if comment["kids"]
          comments(comment["kids"], aggregated_comments:, limit:)
        else
          aggregated_comments << comment["text"]
        end
      end

      aggregated_comments
    end
  end
end
