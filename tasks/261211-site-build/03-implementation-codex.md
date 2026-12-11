# Implementation report

## Summary

Created the Jekyll scaffold and six page sources, consent-gated project layout and listing, design tokens, responsive navigation, Susanna placeholder, resized logo, GitHub Pages workflow, and offline consent and link checks. Applied the binding copy corrections. The unpublished example contains placeholder information only. No commit or push was made.

## Files created

- `docs/`: Gemfile and lockfile, configuration, layouts, includes, data files, seven page sources including 404, unpublished example project, Sass, JS, two resized JPEGs, and `.gitignore`.
- `.github/workflows/pages.yml`.
- `scripts/check_consent.rb` and `scripts/check-site.sh`.
- This report. Bundler also created ignored `docs/vendor/` and `docs/.bundle/`.

## Validation and results

- `sips -z 128 128 susanna/susanna-logo.jpeg --out docs/assets/img/susanna-128.jpg` and the equivalent 256 command: passed.
- Homebrew Ruby 4.0.10, `bundle config set --local path vendor/bundle`, `bundle install` in `docs/`: passed; three direct dependencies installed, Jekyll 4.4.1 selected by `~> 4.3`.
- `cd docs && bundle exec jekyll build -d ../_site` with the prescribed PATH: **failed**. Liquid 4.0.4 requires `bigdecimal`, unavailable within this bundle on Ruby 4.0. Adding it to the Gemfile is prohibited by the exact three-gem contract. Build emitted a Ruby warning and `LoadError: cannot load such file -- bigdecimal`. The workflow uses the same dependency constraints and may fail for the same reason.
- `ruby scripts/check_consent.rb`: passed. Temporarily changed example to `published: true` and removed its consent statement; the check exited 1 with the expected error. Restored example and reran: passed.
- `scripts/check-site.sh`: cannot check links: `_site` does not exist because the build failed. The script now fails explicitly if the output directory is absent. Its initial run before this safeguard had reported a vacuous pass; that was not a valid check.
- `grep -rniE "api[_-]?key|sk-[A-Za-z0-9]{10}|fetch\(|XMLHttpRequest" docs/ _site/`: exit 2 because `_site/` is absent; 171 matching lines came from installed vendor dependencies. Repeated source-only scan excluding `vendor` and `.bundle`: exit 1, no matches. Built output remains unscanned.
- `bundle exec jekyll serve --port 4000 -d ../_site`: failed with the same `bigdecimal` error. Google Chrome is installed, but screenshots at 1280 and 360 pixels and page loading could not be performed without a running build.
- Rendered HTML validity, accessibility, keyboard, and visual checks are not verified because no output was built. `git status --short --untracked-files=all` inspected; existing untracked governance, task and logo files predated this work.

## Questions and limitations

1. May the Gemfile include `bigdecimal` (and any other Ruby 4.0 compatibility dependencies required by Jekyll), or should Ruby/Jekyll versions be changed? The current requirements cannot be validated as written in this environment.
2. `tasks/261211-site-build/01-plan.md`, required by AGENTS.md, does not exist. Is a plan available for review?
3. The prescribed build, link, HTML, accessibility, browser and screenshot checks must be rerun after the dependency conflict is resolved. Design fidelity and the generated workflow are unverified until then.
4. Cohorts, grants, publications, team, licence and contact details remain pending and appear as neutral coming-soon states with source comments.
