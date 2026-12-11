#!/bin/sh
set -eu
ruby -r rexml/document -r uri -r cgi -e '
root = File.expand_path("_site")
abort "_site does not exist; build the site first." unless Dir.exist?(root)
errors = []
Dir.glob("#{root}/**/*.html").each do |file|
  File.read(file).scan(/\b(?:href|src)\s*=\s*["\x27]([^"\x27]+)["\x27]/i).flatten.each do |raw|
    url = CGI.unescapeHTML(raw)
    next if url.empty? || url.start_with?("#", "//") || url.match?(/\A[a-z][a-z0-9+.-]*:/i)
    path = URI::DEFAULT_PARSER.unescape(url.split(/[?#]/, 2).first)
    target = path.start_with?("/") ? File.join(root, path) : File.expand_path(path, File.dirname(file))
    target = File.join(target, "index.html") if File.directory?(target)
    errors << "#{file.delete_prefix(root + "/")}: #{url}" unless target.start_with?(root + "/") && File.file?(target)
  end
end
abort errors.join("\n") unless errors.empty?
puts "Internal href and src check passed."
'
