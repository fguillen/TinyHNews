module TinyHNews
  class Story
    attr_reader :id, :by, :descendants, :kids, :score, :time, :title, :type, :url, :text, :comments, :article

    def initialize(id)
      @id = id
    end

    def wrap
      fetch
      scrap
      load_comments
      self
    end

    private

    def fetch
      response = TinyHNews::API.story(@id)
      @title = response["title"]
      @type = response["type"]
      @by = response["by"]
      @url = response["url"]
      @text = response["text"]
      @kids = response["kids"]
      @score = response["score"]
      @time = response["time"]
      @article = nil
    end

    def scrap
      @article = TinyHNews::Scraper.to_markdown(@url)
    end

    def load_comments
      return [] unless @kids

      @comments = fetch_comments(comment_ids: @kids)
    end

    def fetch_comments(comment_ids:, aggregated_comments: [], limit: 100)
      comment_ids.each do |comment_id|
        break if aggregated_comments.size >= limit

        comment = TinyHNews::API.comment(comment_id)

        aggregated_comments << comment["text"]
        fetch_comments(comment_ids: comment["kids"], aggregated_comments:, limit:) if comment["kids"]&.any?
      end

      aggregated_comments
    end
  end
end
