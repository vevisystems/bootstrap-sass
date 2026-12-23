require 'rake/testtask'
Rake::TestTask.new do |t|
  t.libs << "test"
  t.test_files = FileList['test/*_test.rb']
  t.verbose = true
end

desc 'Dumps output to a CSS file for testing'
task :debug do
  require 'sass-embedded'
  path = './vendor/assets/stylesheets'
  %w(bootstrap bootstrap-responsive).each do |file|
    css = Sass.compile("#{path}/#{file}.scss", load_paths: [path]).css
    File.write("./#{file}.css", css)
  end
end

task default: :test
