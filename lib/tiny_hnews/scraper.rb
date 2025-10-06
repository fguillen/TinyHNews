require "reverse_markdown"
require "faraday"

module TinyHNews
  class Scraper
    def self.to_markdown(url)
      html = to_html(url)
      ReverseMarkdown.convert html
    rescue StandardError => e
      puts "[TinyHNews::Scraper] Error fetching or converting URL #{url}: #{e.message}"
      nil
    end

    def self.to_html(url)
      Faraday.get(url).body
    end
  end
end
