module TinyHNews
  class Story
    attr_reader :id, :by, :descendants, :kids, :score, :time, :title, :type, :url, :text, :comments, :article

    def initialize(id:, comments_depth: 2, comments_limit: 10)
      @id = id
      @comments_depth = comments_depth
      @comments_limit = comments_limit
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
      @descendants = response["descendants"]
      @article = nil
    end

    def scrap
      @article = TinyHNews::ToMarkdown.from_url(@url)
    end

    def load_comments
      return [] unless @kids

      @comments = fetch_comments(comment_ids: @kids)
    end

    def fetch_comments(
      comment_ids:,
      aggregated_comments: [],
      current_depth: 0
    )
      comment_ids.each do |comment_id|
        break if aggregated_comments.size >= @comments_limit

        comment = TinyHNews::API.comment(comment_id)

        aggregated_comments << ToMarkdown.from_hml(comment["text"]).strip

        next if current_depth + 1 >= @comments_depth
        next if comment["kids"].nil? || comment["kids"].empty?

        fetch_comments(
          comment_ids: comment["kids"],
          aggregated_comments:,
          current_depth: current_depth + 1
        )
      end

      aggregated_comments
    end
  end
end
