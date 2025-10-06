require "kramdown"
require "faraday"

module TiniyHNews
  class Scraper
    def self.to_markdown(url)
      html = to_html(url)
      Kramdown::Document.new(html, input: "html").to_kramdown
    end

    def self.to_html(url)
      Faraday.get(url).body
    end
  end
end
