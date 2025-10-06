# frozen_string_literal: true

require "test_helper"

class TestTiniyHNews < Minitest::Test
  def test_that_it_has_a_version_number
    refute_nil ::TiniyHNews::VERSION
  end
end
