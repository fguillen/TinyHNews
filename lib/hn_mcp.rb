# frozen_string_literal: true

require_relative "hn_mcp/version"
require_relative "hn_mcp/api"
require_relative "hn_mcp/news"
require_relative "hn_mcp/story"
require_relative "hn_mcp/scraper"

module HNMCP
  class Error < StandardError; end
  # Your code goes here...
end
