# Sitemap and Jekyll structure (cc)

| Page | URL | Source |
|---|---|---|
| Home | / | docs/index.md (layout: home) |
| Teaching | /teaching/ | docs/teaching.md; schedule in docs/_data/schedule.yml |
| Materials | /materials/ | docs/materials.md; docs/_data/materials.yml (cohorts → items), references.yml |
| Grant & Publication | /grants-publications/ | docs/grants-publications.md; docs/_data/grants.yml, publications.yml |
| Community | /community/ | docs/community.md; lists the projects collection |
| Project | /community/projects/<slug>/ | docs/_projects/<slug>.md (layout: project; requires consent:) |
| About | /about/ | docs/about.md |
| 404 | /404.html | docs/404.md |

Navigation is defined in docs/_data/navigation.yml.

Required front matter for a project:
title, authors[], cohort, summary, image (optional, with alt), consent:
{ statement, date }. A project without consent.statement is unpublished:
the layout and the listing both skip it, and a CI check fails the build.

Build: GitHub Actions (.github/workflows/pages.yml) with pinned Ruby 4.0 (matches local) and
Jekyll 4.3 via docs/Gemfile; plugins jekyll-seo-tag and jekyll-sitemap only.
