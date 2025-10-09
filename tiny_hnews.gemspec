# frozen_string_literal: true

require_relative "lib/tiny_hnews/version"

Gem::Specification.new do |spec|
  spec.name = "tiny_hnews"
  spec.version = TinyHNews::VERSION
  spec.authors = ["Fernando Guillén Suárez"]
  spec.email = ["fguillen.mail@gmail.com"]

  spec.summary = "Fetch and display top stories from Hacker News."
  spec.description = "A command-line tool to fetch and display top stories from Hacker News, including comments and article content."
  spec.homepage = "https://github.com/fguillen/TinyHNews"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "https://github.com/fguillen/TinyHNews/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore test/ .rubocop.yml])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday"
  spec.add_dependency "json"
  spec.add_dependency "reverse_markdown"

  spec.add_development_dependency "debug"
  spec.add_development_dependency "minitest"
  spec.add_development_dependency "mocha"
  spec.add_development_dependency "rake"
  spec.add_development_dependency "rubocop"
  spec.add_development_dependency "webmock"
end
