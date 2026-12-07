# Админаас (Pages CMS) шинэ гишүүн, төсөл нэмэхэд MN, EN профайл хуудсыг автоматаар үүсгэнэ.
# Гараар бичсэн хуудас (жишээ нь research/wildfire.md) байвал түүнийг хэвээр үлдээнэ.
module AutoPages
  class Generator < Jekyll::Generator
    safe true
    priority :high

    def generate(site)
      # Гишүүн устгагдвал зөвхөн түүнд хамаарах бүтээлүүд сайтаас (жагсаалт, нүүр, BibTeX) хасагдана.
      # Хамтын бүтээл аль нэг гишүүн нь үлдсэн бол харагдсаар байна.
      ids = (site.data['team'] || []).map { |m| m['id'].to_s }
      site.data['publications'] = (site.data['publications'] || []).select { |p| (Array(p['members']).map(&:to_s) & ids).any? }

      urls = site.pages.map(&:url)
      add = lambda do |url, data, include|
        [['mn', ''], ['en', '/en']].each do |lang, prefix|
          full = "#{prefix}/#{url}"
          next if urls.include?(full)
          page = Jekyll::PageWithoutAFile.new(site, site.source, File.dirname(full), 'index.html')
          page.data.merge!(data, 'layout' => 'default', 'lang' => lang, 'permalink' => full)
          page.content = "{% include #{include} %}"
          site.pages << page
          urls << full
        end
      end

      (site.data['team'] || []).each do |m|
        next if m['id'].to_s.empty?
        add.call("team/#{m['id']}/", { 'key' => 'team', 'member' => m['id'] }, 'member.html')
      end

      (site.data['projects'] || []).each do |p|
        p['page'] = "research/#{Jekyll::Utils.slugify(p.dig('name', 'en').to_s)}/" if p['page'].to_s.empty?
        add.call(p['page'], { 'key' => 'research', 'project' => p['page'] }, 'project-page.html')
      end
    end
  end
end
