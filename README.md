# MonIoTR вэб сайт

ШУТИС-МХТС-ийн IoT судалгааны баг (MonIoTR)-ийн хоёр хэлтэй вэб сайт. GitHub Pages (Jekyll) дээр ажилладаг: файл засаж commit хийхэд сайт 1–2 минутад шинэчлэгдэнэ.

## Агуулга засах

Бүх агуулга `_data/` хавтсанд. GitHub дээр файлаа нээж ✏️ (Edit) дарж засаад **Commit changes** дарна.

| Юу | Файл |
|---|---|
| Мэдээ нэмэх | **Админ хэсэг** (сайтын доод хэсэгт "Админ" холбоос → [Pages CMS](https://app.pagescms.org)), эсвэл `_news/` хавтсанд нэг мэдээ = нэг `.md` файл |
| Бүтээл нэмэх | `_data/publications.yml` (`type`: journal, intl, local, book; `members`: гишүүдийн id) |
| Гишүүний мэдээлэл | Админ → **Багийн гишүүд** (эсвэл `_data/team.yml`), зураг `assets/img/team/` |
| Судалгааны чиглэл | `_data/areas.yml` |
| Бүтээлийн DOI/PDF/код/шагнал | `_data/publications.yml` (`doi`, `pdf`, `code`, `award` талбар) |
| ORCID, Google Scholar, ResearchGate | `_data/team.yml` (`orcid`, `scholar`, `researchgate`) |
| Оюутан, төгсөгч | `_data/students.yml` |
| "Бидэнтэй нэгдэх" сэдвүүд | `_data/topics.yml` |
| Тоног төхөөрөмж (/equipment/ хуудас) | **Админ хэсэг** → "Тоног төхөөрөмж", эсвэл `_data/facilities.yml` (`count` тоо ширхэг, `image` заавал биш) |
| Түнш байгууллага | `_data/partners.yml` |
| Төслийн гишүүд, холбогдох бүтээл | `_data/projects.yml` (`members`, `match` түлхүүр үг; `funding`, `image` заавал биш) |
| Төсөл | Админ → **Төслүүд** (эсвэл `_data/projects.yml`) |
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

## Шинэ гишүүн эсвэл төсөл нэмэхэд

Гишүүн, төслийн профайл хуудас (MN, EN) `_plugins/auto_pages.rb`-ээр `team.yml`, `projects.yml`-аас автоматаар үүснэ. Шинэ төслийн хаяг англи нэрээс гарна (жишээ нь `research/new-smart-farm/`). Үүний тулд сайт GitHub Actions-ээр build хийгддэг (`.github/workflows/pages.yml`, Settings → Pages → Source: GitHub Actions).
