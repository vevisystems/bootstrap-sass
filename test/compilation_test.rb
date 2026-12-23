require 'test_helper'

class CompilationTest < Test::Unit::TestCase
  def test_compilation
    path = 'vendor/assets/stylesheets'
    %w(bootstrap bootstrap-responsive).each do |file|
      assert_nothing_raised do
        Sass.compile("#{path}/#{file}.scss", load_paths: [path], logger: Sass::Logger.silent)
      end
    end
  end
end
