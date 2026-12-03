# MonIoTR вэб сайт

ШУТИС-МХТС-ийн IoT судалгааны баг (MonIoTR)-ийн хоёр хэлтэй вэб сайт. GitHub Pages (Jekyll) дээр ажилладаг: файл засаж commit хийхэд сайт 1–2 минутад шинэчлэгдэнэ.

## Агуулга засах

Бүх агуулга `_data/` хавтсанд. GitHub дээр файлаа нээж ✏️ (Edit) дарж засаад **Commit changes** дарна.

| Юу | Файл |
|---|---|
| Мэдээ нэмэх | **Админ хэсэг** (сайтын доод хэсэгт "Админ" холбоос → [Pages CMS](https://app.pagescms.org)), эсвэл `_news/` хавтсанд нэг мэдээ = нэг `.md` файл |
| Бүтээл нэмэх | `_data/publications.yml` (`type`: journal, intl, local, book; `members`: гишүүдийн id) |
| Гишүүний мэдээлэл | `_data/team.yml`, зураг `assets/img/` |
| Судалгааны чиглэл | `_data/areas.yml` |
| Төсөл | `_data/projects.yml` |
| Цэс, товч, ерөнхий бичвэр | `_data/i18n.yml` |
| Түймрийн төслийн хуудас | `research/wildfire.md`, `en/research/wildfire.md` |

Бичвэр бүр `mn:` болон `en:` хоёр хувилбартай. Нэгийг нь засвал нөгөөг нь бас засна уу.

Жишээ мэдээ (`_news/2027-03-01-new-project.md`):

```markdown
---
title: "Гарчиг"
title_en: "Title"
date: 2027-03-01
image: /assets/img/news/photo.jpg   # заавал биш
body_en: "Short English text."
---
Монгол агуулга.
```

## Админ хэсэг (Pages CMS)

1. https://app.pagescms.org руу GitHub бүртгэлээр нэвтэрнэ.
2. `iot-team` repo-г сонгоно. Тохиргоо нь `.pages.yml` файлд.
3. Бусад гишүүнд засах эрх өгөх: GitHub дээр repo → Settings → Collaborators → гишүүний GitHub бүртгэлийг нэмнэ.

## Домэйн

`sict.edu.mn` дэд домэйн холбохдоо: Settings → Pages → Custom domain, мөн `_config.yml` доторх `baseurl`-ийг `""` болгоно.

## Компьютер дээр үзэх

```
gem install jekyll kramdown-parser-gfm
jekyll serve
```
