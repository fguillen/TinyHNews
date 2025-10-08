require "reverse_markdown"
require "faraday"

module TinyHNews
  class ToMarkdown
    def self.from_url(url)
      html = fetch(url)
      doc = Nokogiri::HTML(html)
      body = doc.at("body").to_html
      from_hml(body)
    rescue StandardError => e
      puts "[TinyHNews::ToMarkdown] Error fetching or converting URL #{url}: #{e.message}"
      nil
    end

    def self.from_hml(html)
      ReverseMarkdown.convert(html, unknown_tags: :bypass)
    end

    def self.fetch(url)
      Faraday.get(url).body
    end
  end
end
