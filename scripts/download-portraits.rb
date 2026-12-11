require "tempfile"
require "yaml"

root = File.expand_path("..", __dir__)
source = File.read(File.join(root, "people", "index.md"))
page = YAML.safe_load(source.split(/^---\s*$\n/, 3).fetch(1))
directory = File.join(root, "people", "img")
failures = []

page.fetch("groups").each do |group|
  group.fetch("people").each do |person|
    next unless person["image"] && person["image_source"]

    destination = File.join(directory, person.fetch("image"))
    next if File.size?(destination)

    Tempfile.create(["portrait", ".download"], directory) do |file|
      downloaded = system(
        "curl", "--fail", "--silent", "--show-error", "--location",
        "--retry", "2", "--connect-timeout", "10", "--max-time", "60",
        "--output", file.path, person.fetch("image_source")
      )
      content_type = IO.popen(["file", "-b", "--mime-type", file.path], &:read).strip
      if downloaded && content_type.start_with?("image/")
        File.rename(file.path, destination)
      else
        failures << person.fetch("name")
      end
    end
  end
end

abort "Portrait downloads failed for #{failures.join(', ')}" unless failures.empty?
