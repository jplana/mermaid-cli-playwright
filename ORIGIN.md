# Project Origin

This repository was created from the codebase of `mermaid-js/mermaid-cli`:
- Upstream: https://github.com/mermaid-js/mermaid-cli

## Why a new repository (not a GitHub fork)?

While it started as a fork, it intentionally diverges:
- **Rendering backend**: Playwright instead of Puppeteer.
- **Browser engine flexibility**: supports Chromium, Firefox, and especially **WebKit**.

Keeping this as a separate repository makes the purpose and maintenance direction explicit, and avoids confusion about support expectations and release cadence compared to upstream.

## Relationship to upstream

- This is **not** an official repository of the Mermaid project.
- Upstream remains the canonical `mermaid-cli`.
- Where possible, bugfixes can be upstreamed, but this repo may carry changes that are specific to Playwright and multi-browser behavior.

