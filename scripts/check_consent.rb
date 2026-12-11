require 'yaml'
require 'date'
require 'pathname'
errors = []
Dir.glob('docs/_projects/**/*.{md,markdown,html}').each do |file|
  text = File.read(file)
  match = text.match(/\A---\s*\n(.*?)\n---\s*(?:\n|\z)/m)
  unless match
    errors << "#{file}: missing front matter"
    next
  end
  data = YAML.safe_load(match[1], permitted_classes: [Date, Time], aliases: false) || {}
  next if data['published'] == false
  consent = data['consent']
  if !consent.is_a?(Hash) || %w[statement date].any? { |key| consent[key].nil? || consent[key].to_s.strip.empty? }
    errors << "#{file}: published project requires consent.statement and consent.date"
  end
rescue Psych::Exception => e
  errors << "#{file}: invalid front matter: #{e.message}"
end
if errors.empty?
  puts 'Consent check passed.'
else
  warn errors.join("\n")
  exit 1
end
