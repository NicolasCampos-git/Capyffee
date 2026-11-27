require_relative "version"

Gem::Specification.new do |spec|
  spec.name = "capy-ffee-shop"
  spec.version = CapyFfeeShop::VERSION
  spec.authors = ["NicolasCampos-git"]
  spec.email = ["nicolasalejocampos@outlook.es"]

  spec.summary = "No description. Add one."
  spec.homepage = "https://github.com/capy-ffee-shop"
  spec.license = "None specified yet"
  spec.required_ruby_version = CapyFfeeShop::MINIMUM_RUBY_VERSION

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.files = Dir[
    "lib/**/*",
    "src/**/*",
    "LICENSE*.txt",
    "README.md",
    "CHANGELOG.md"
  ]

  spec.add_dependency "foobara", ">= 0.8.0", "< 2.0.0"

  spec.require_paths = ["lib"]
  spec.metadata["rubygems_mfa_required"] = "true"
end
