# frozen_string_literal: true

require_relative "lib/bundler/vcr/inspector/version"

Gem::Specification.new do |spec|
  spec.name          = "bundler-vcr-inspector"
  spec.version       = Bundler::Vcr::Inspector::VERSION
  spec.authors       = ["Ndivhuwo"]
  spec.email         = ["ndivhuwoj21@gmail.com"]

  spec.summary       = "Audit, simulate, and inspect Ruby Bundler VCR test cassettes"
  spec.description   = "An offline network analyzer and dependency resolver simulator for Ruby Bundler real-world VCR test suites. Identifies redundant lookups, validates pairing integrity, and generates minimal air-gapped mirror manifests."
  spec.homepage      = "https://github.com/ndivhuwo/bundler-vcr-inspector"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = Dir.chdir(__dir__) do
    Dir["{lib,bin}/**/*", "LICENSE*", "README*", "bundler-vcr-inspector.gemspec"]
  end
  spec.bindir        = "bin"
  spec.executables   = ["bundler-vcr-inspector"]
  spec.require_paths = ["lib"]
end
