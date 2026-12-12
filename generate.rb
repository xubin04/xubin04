require "yaml"

def links(items)
  items.map { |label, url| "[#{label}](#{url})" }.join(" · ")
end

profile = YAML.safe_load(File.read("profile.yml", encoding: "UTF-8"))
sections = [
  "<!-- Generated from profile.yml -->",
  "## #{profile.fetch('name')}",
  profile.fetch("intro"),
  profile.fetch("research"),
  links(profile.fetch("links")),
  "### Selected work"
]

profile.fetch("work").each do |item|
  title = "**[#{item.fetch('name')}](#{item.fetch('url')})**"
  heading = [title, item["info"]].compact.join(" · ")
  sections << "#{heading}<br>\n#{item.fetch('description')} #{links(item.fetch('links'))}"
end

File.write("README.md", sections.join("\n\n") + "\n", encoding: "UTF-8")
