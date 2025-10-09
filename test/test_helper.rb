# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require_relative "../lib/tiny_hnews"

require "minitest/autorun"
require "mocha/minitest"
require "debug"
require "webmock/minitest"
