require 'json'
require 'nokogiri'
require 'uri'
require 'yaml'

ROOT = File.expand_path(ARGV.fetch(0, '_site'))
PATHS = %w[/ /students/ /awards/ /service/ /misc/].freeze
SLUG = /\A[a-z0-9]+(?:-[a-z0-9]+)*\z/
config = YAML.safe_load_file('_config.yml', aliases: true)
origin = URI.join(config.fetch('url'), config.fetch('baseurl') + '/')
errors = []

def data(name)
  YAML.safe_load_file("_data/#{name}.yml")
end

def output_path(url_path)
  file = File.join(ROOT, URI::DEFAULT_PARSER.unescape(url_path.delete_prefix('/')))
  url_path.end_with?('/') ? File.join(file, 'index.html') : file
end

def document(url_path)
  @documents ||= {}
  @documents[url_path] ||= Nokogiri::HTML5.parse(File.read(output_path(url_path), encoding: 'UTF-8'))
end

topics = data('research')
papers = topics.flat_map { |topic| topic.fetch('papers') }
ids = (topics + papers).map { |entry| entry.fetch('id') }
errors << 'Duplicate or invalid research IDs' unless ids.uniq == ids && ids.all? { |id| SLUG.match?(id) }
topics.each do |topic|
  errors << "Missing topic title or description: #{topic['id']}" if %w[title description].any? { |key| topic[key].to_s.strip.empty? }
end
papers.each do |paper|
  id = paper.fetch('id')
  errors << "Missing paper fields: #{id}" if %w[title authors journal].any? { |key| paper[key].to_s.strip.empty? } || !paper['authors'].is_a?(Array) || paper['authors'].empty?
  errors << "Missing publication year or status: #{id}" unless paper['year'] || paper['status']
  Array(paper['media']).each do |mention|
    errors << "Missing media title or URL: #{id}" if %w[title url].any? { |key| mention[key].to_s.strip.empty? }
  end
end
honors = data('honors')
honors.each do |honor|
  errors << "Missing award title or year" if %w[title year].any? { |key| honor[key].to_s.strip.empty? }
  next unless honor['paper_id']
  errors << "Unknown award paper: #{honor['paper_id']}" unless papers.any? { |paper| paper['id'] == honor['paper_id'] }
end
honor_ids = honors.filter_map { |honor| honor['id'] }
errors << 'Duplicate honor IDs' unless honor_ids.uniq == honor_ids
data('students').each do |group|
  group.fetch('students').each do |student|
    name = student.fetch('name')
    Array(student['honor_ids']).each do |id|
      errors << "Unknown honor for #{name}: #{id}" unless honor_ids.include?(id)
    end
    Array(student['research']).each do |work|
      if work['paper_id']
        errors << "Unknown paper for #{name}: #{work['paper_id']}" unless papers.any? { |paper| paper['id'] == work['paper_id'] }
      elsif work['title'].to_s.strip.empty?
        errors << "Missing research title for #{name}"
      end
    end
  end
end
data('gallery').each do |photo|
  errors << "Missing photo fields: #{photo['src']}" if %w[src alt].any? { |key| photo[key].to_s.strip.empty? } ||
    !%w[width height].all? { |key| photo[key].is_a?(Integer) && photo[key].positive? }
end

titles = []
PATHS.each do |path|
  url = URI.join(origin, path.delete_prefix('/'))
  doc = document(url.path)
  errors << "#{path}: missing main, h1, or document language" unless doc.css('main').size == 1 && doc.css('h1').size == 1 && !doc.at_css('html')['lang'].to_s.empty?
  errors << "#{path}: duplicate HTML IDs" unless doc.css('[id]').map { |node| node['id'] }.uniq.length == doc.css('[id]').length
  errors << "#{path}: missing image alternative text or dimensions" if doc.css('main img').any? { |node| %w[alt width height].any? { |attr| node[attr].to_s.strip.empty? } }
  titles << doc.at_css('title')&.text
  metadata = {
    canonical: doc.at_css('link[rel=canonical]')&.[]('href'),
    og_url: doc.at_css('meta[property="og:url"]')&.[]('content'),
    description: doc.at_css('meta[name=description]')&.[]('content'),
    image: doc.at_css('meta[property="og:image"]')&.[]('content')
  }
  errors << "#{path}: incomplete or nonproduction metadata" unless metadata.values.none? { |v| v.to_s.empty? } &&
    metadata.values_at(:canonical, :og_url).all? { |value| value == url.to_s }

  refs = doc.css('a[href], link[href], script[src], img[src]').map { |node| node['href'] || node['src'] }
  refs << metadata[:image] if metadata[:image]
  refs.uniq.each do |ref|
    target = URI.join(url, ref)
    next unless %w[http https].include?(target.scheme) && target.host == origin.host
    unless File.file?(output_path(target.path))
      errors << "#{path}: missing local target #{ref}"
      next
    end
    next unless target.fragment && (target.path.end_with?('/') || target.path.end_with?('.html'))
    fragment = URI::DEFAULT_PARSER.unescape(target.fragment)
    errors << "#{path}: missing anchor #{ref}" unless document(target.path).css('[id]').any? { |node| node['id'] == fragment }
  rescue URI::InvalidURIError
    errors << "#{path}: invalid URL #{ref}"
  end
end
errors << 'Page titles are missing or duplicated' if titles.any? { |title| title.to_s.empty? } || titles.uniq != titles

home = document(origin.path)
errors << 'Rendered paper IDs or order differ from the data' unless home.css('article.kh-preview__paper').map { |article| article['id'] } == papers.map { |paper| paper['id'] }
graph = JSON.parse(home.at_css('script[type="application/ld+json"]').text).fetch('@graph')
errors << 'Missing profile structured data' unless %w[ProfilePage Person WebSite].all? { |type| graph.any? { |node| node['@type'] == type } }
errors << 'Structured data contains a local preview URL' if JSON.generate(graph).match?(/localhost|127\.0\.0\.1/)

sitemap_url = URI.join(origin, 'sitemap.xml')
sitemap = Nokogiri::XML(File.read(output_path(sitemap_url.path)), &:strict)
indexed = sitemap.xpath('//*[local-name()="loc"]').map(&:text)
errors << 'The sitemap omits one of the main pages' unless PATHS.all? { |path| indexed.include?(URI.join(origin, path.delete_prefix('/')).to_s) }
robots = File.read(output_path(URI.join(origin, 'robots.txt').path))
errors << 'robots.txt does not advertise the production sitemap' unless robots.lines.any? { |line| line.strip == "Sitemap: #{sitemap_url}" }

abort errors.join("\n") unless errors.empty?
puts "Checked #{PATHS.length} pages, #{papers.length} paper IDs, internal links, image assets, and production metadata. External links were not fetched."
