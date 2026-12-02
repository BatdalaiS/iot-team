# MoNIoTR вэб сайт

ШУТИС-МХТС-ийн IoT судалгааны баг (MoNIoTR)-ийн хоёр хэлтэй вэб сайт. GitHub Pages (Jekyll) дээр ажилладаг: файл засаж commit хийхэд сайт 1–2 минутад шинэчлэгдэнэ.

## Агуулга засах

Бүх агуулга `_data/` хавтсанд. GitHub дээр файлаа нээж ✏️ (Edit) дарж засаад **Commit changes** дарна.

| Юу | Файл |
|---|---|
| Мэдээ нэмэх | `_data/news.yml` (шинэ мэдээг жагсаалтын эхэнд) |
| Бүтээл нэмэх | `_data/publications.yml` (`type`: journal, intl, local, book; `members`: гишүүдийн id) |
| Гишүүний мэдээлэл | `_data/team.yml`, зураг `assets/img/` |
| Судалгааны чиглэл | `_data/areas.yml` |
| Төсөл | `_data/projects.yml` |
| Цэс, товч, ерөнхий бичвэр | `_data/i18n.yml` |
| Түймрийн төслийн хуудас | `research/wildfire.md`, `en/research/wildfire.md` |

Бичвэр бүр `mn:` болон `en:` хоёр хувилбартай. Нэгийг нь засвал нөгөөг нь бас засна уу.

Жишээ мэдээ:

```yaml
- date: "2027.03"
  title: {mn: Гарчиг, en: Title}
  text: {mn: "Товч агуулга.", en: "Short summary."}
```

## Домэйн

`sict.edu.mn` дэд домэйн холбохдоо: Settings → Pages → Custom domain, мөн `_config.yml` доторх `baseurl`-ийг `""` болгоно.

## Компьютер дээр үзэх

```
gem install jekyll kramdown-parser-gfm
jekyll serve
```
