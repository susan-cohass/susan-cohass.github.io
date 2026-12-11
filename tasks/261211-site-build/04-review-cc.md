# 04-review-cc: site build v1

**Decision: conditional pass.** The site is ready for the user's design review. It is not yet released.

## Verified by cc
- `jekyll build` (Ruby 4.0.10, Jekyll 4.4.1): success, no warnings.
- scripts/check-site.sh: all internal href/src resolve.
- scripts/check_consent.rb: passes. Codex confirmed that it fails on a published project without consent.
- No secrets, fetch/XHR, CDNs, fonts or analytics. External URLs appear only as outbound links.
- Privacy scan: no author email, name, partner, venue or rubric text anywhere in the repo.
  content/, docs/vendor and docs/.bundle are gitignored.
- Screenshots in artifacts/: desktop at 1280 px (home, teaching), mobile at 360 px (home, teaching,
  community via iframe, because headless Chrome can't size a window below about 500 px).

## Defects found and fixed by cc
1. The desktop nav was invisible: a closed `<details>` hides its content whatever the CSS. Split into
   nav-wide (≥760 px) and a nav-narrow disclosure.
2. The grid could overflow on narrow screens: changed to minmax(0,1fr) columns.
3. The hero repeated the course title: rewrote the subtitle in docs/index.md.
4. Gemfile: added `bigdecimal` (needed on Ruby 4.0; cc amendment in 01-plan); added the
   x86_64-linux platform to Gemfile.lock for the Actions build.
5. 01-plan.md was missing (cc's omission): written.
6. The Codex run log, which contained local paths, was moved out of the repo.

## Follow-up (non-blocking)
- The network-diagram edges are lighter than the --ink spec; make them darker in the next pass.
- Keyboard and screen-reader pass on the Susanna popover: to do before release.
- The Actions workflow is unverified until the first push.

## Files changed
docs/**, scripts/check_consent.rb, scripts/check-site.sh, .github/workflows/pages.yml,
tasks/261211-site-build/*
