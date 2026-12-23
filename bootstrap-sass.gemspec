Gem::Specification.new do |s|
  s.name = "bootstrap-sass"
  s.version = '2.3.2.2v6'
  s.authors = ["Thomas McDonald"]
  s.email = 'tom@conceptcoding.co.uk'
  s.summary = "Twitter's Bootstrap, converted to Sass and ready to drop into Rails or Compass"
  s.homepage = "http://github.com/thomas-mcdonald/bootstrap-sass"
  s.license = "Apache 2.0"

  s.add_development_dependency 'rake'
  s.add_development_dependency 'test-unit'
  s.add_runtime_dependency     'dartsass-sprockets'

  s.files      = `git ls-files`.split("\n")
  s.test_files = `git ls-files -- test/*`.split("\n")
end