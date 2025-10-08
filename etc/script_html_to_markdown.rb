URL = "https://en.wikipedia.org/wiki/Ortega_hypothesis"

require "nokogiri"
require "html2markdown"
require "faraday"
require "reverse_markdown"

html = Faraday.get(URL).body
doc = Nokogiri::HTML(html)
body = doc.at("body").to_html

rm = ReverseMarkdown.convert(body, unknown_tags: :bypass)
h2m = HTMLPage.new(contents: body).markdown
