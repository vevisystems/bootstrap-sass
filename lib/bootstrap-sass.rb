module Bootstrap
  class FrameworkNotFound < StandardError; end

  def self.load!
    raise Bootstrap::FrameworkNotFound, "bootstrap-sass requires Rails" unless defined?(::Rails)

    # ie-hex-str, the only helper the stylesheets need, is built into Dart Sass
    require 'dartsass-sprockets'
    require 'bootstrap-sass/engine'
  end
end

Bootstrap.load!
