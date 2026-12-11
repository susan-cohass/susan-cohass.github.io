# 00-brief: Jekyll site build v1 (codex)

- Task: 261211-site-build · Spec: TASK-v3.md (P3) · Agent: codex · Owner: cc

## Objective
Build the Jekyll site in docs/ exactly per the design system and sitemap,
filled with the accepted copy.

## Inputs
- ../261211-site-design/design-system-cc.md (visual spec: binding)
- ../261211-site-design/sitemap-cc.md (structure: binding)
- ../261211-site-content/02-content-agy.md (copy, accepted by cc; keep TODO(user)
  markers visible as HTML comments plus a subtle "Coming soon" note on the page,
  never as fake content)
- ../261211-site-content/04-review-cc.md (binding corrections to the copy)
- ../../susanna/susanna-logo.jpeg (source image)

## Authorized paths
- docs/** (create)
- .github/workflows/pages.yml (create)
- scripts/check-site.sh, scripts/check_consent.rb (create)
- tasks/261211-site-build/03-implementation-codex.md, tasks/261211-site-build/artifacts/**

## Prohibited
content/ (confidential: do not open), susanna/ (read-only), governance files
(CLAUDE.md, AGENTS.md, AGY.md, roles.yaml, project.yaml, TASK-*.md), other
task folders, git commit/push, any network access except `bundle install`
for gems listed below.

## Technical contract
- docs/Gemfile: jekyll ~> 4.3, jekyll-seo-tag, jekyll-sitemap; nothing else.
  Run with Homebrew Ruby: export PATH="/opt/homebrew/opt/ruby/bin:$(/opt/homebrew/opt/ruby/bin/ruby -e 'puts Gem.user_dir')/bin:$PATH".
  `bundle install` is authorized (local vendor path: docs/vendor is gitignored: add
  `vendor/` and `.bundle/` to docs/.gitignore).
- _config.yml: url https://susan-cohass.github.io, baseurl "", collections.projects
  output true permalink /community/projects/:name/, exclude vendor, Gemfile*.
- Layouts: default, home, page, project. Includes: header, footer, nav,
  susanna (placeholder), network-svg, section-path, consent.
- _data: navigation.yml, schedule.yml (13 weeks from copy), materials.yml,
  references.yml, grants.yml, publications.yml (empty lists with a commented
  example entry).
- Projects: add one sample project `docs/_projects/example-project.md` with
  `published: false` and a full front-matter example, including consent.
  Community listing shows only projects with consent.statement; empty state:
  "Projects from the first cohort will appear here."
- scripts/check_consent.rb: fail (exit 1) if any published project lacks
  consent.statement or consent.date. Run it in the workflow before the build.
- Susanna: button + popover per design system; vanilla JS ≤ 40 lines in
  docs/assets/js/susanna.js; no fetch/XHR; Esc and outside-click close; focus
  returns to the button.
- Images: generate docs/assets/img/susanna-128.jpg and -256.jpg with `sips`
  (macOS built-in). Use srcset.
- CSS: one Sass entry docs/assets/css/main.scss with tokens as CSS custom
  properties named exactly as the design system.
- Workflow: actions/checkout, ruby/setup-ruby (ruby-version 4.0,
  bundler-cache, working-directory docs), consent check, jekyll build
  -s docs -d _site with JEKYLL_ENV=production, actions/upload-pages-artifact,
  actions/deploy-pages. Trigger: push to main + workflow_dispatch.
- No external fonts, CDNs, analytics, iframes, or third-party scripts.

## Validation (run all; paste results into the report)
1. `cd docs && bundle exec jekyll build -d ../_site` succeeds with no warnings
2. `ruby scripts/check_consent.rb` passes; set example to published: true
   without consent and confirm it fails, then revert
3. `scripts/check-site.sh`: checks that every internal href/src in _site resolves
   (shell or Ruby, no new gems)
4. `grep -rniE "api[_-]?key|sk-[A-Za-z0-9]{10}|fetch\(|XMLHttpRequest" docs/ _site/` returns nothing relevant
5. Serve on port 4000 and save screenshots of every page at 1280 px and 360 px
   to artifacts/ if a headless browser is available; otherwise say so.

## Definition of done
All pages from the sitemap exist and render; the design tokens match; the
checks pass; 03-implementation-codex.md is written (files, commands, results,
limitations). Do not commit.
