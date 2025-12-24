# Jest → Playwright Runner (Staged) Plan

Goal: avoid a big-bang migration, reduce test wall-clock time, and improve cross-browser confidence (Chromium/Firefox/WebKit) with better debug artifacts.

## Phase 0 — Baseline + Test Tiers (1 PR)

- Introduce two tiers:
  - `test:unit`: fast tests that do **not** require a browser process.
  - `test:render`: browser/integration tests that exercise rendering.
- Keep `npm test` as the default initially, but start tracking timing in CI (step duration is enough).

## Phase 1 — Reduce Redundant Work in Existing Jest Suite (1–2 PRs)

### 1) Stop running the same matrix via two entrypoints

- Keep a **small CLI smoke set** that validates:
  - option parsing (`--input`, `--output`, `--outputFormat`, `--playwrightConfigFile`, `--browser`)
  - stdin/stdout behavior
  - config/css loading and error messages
- Move the full workflow rendering matrix to **only one** entry point (prefer Node API `run()`), to avoid repeatedly spawning `node src/cli.js`.

### 2) Control concurrency intentionally

- Run the big workflow matrix with low concurrency or serialized loops to reduce timeouts and resource contention.
- Let CI parallelism come from “test sharding” or runner workers, not from launching many browsers at once.

## Phase 2 — Add `@playwright/test` for Rendering/Integration (1 PR, no Jest removal)

- Add Playwright runner alongside Jest:
  - `npm run test:pw` → `playwright test`
  - Keep Jest as `npm run test:unit` for pure logic tests.
- Move browser-heavy tests into Playwright runner:
  - the `run()` workflow matrix
  - selected `renderMermaid()` cases that depend on browser behavior
- Benefits expected:
  - better browser lifecycle management and cleanup
  - projects-based cross-browser matrix
  - traces/screenshots/videos for flaky failures
  - no `--experimental-vm-modules` ESM friction

## Phase 3 — Multi-Browser Without Tripling Runtime (1–2 PRs)

### CI split: PR vs. nightly

- PR gating:
  - run Playwright integration tests on **Chromium only** (fastest, covers PDF).
- Nightly (or optional/allow-failure job):
  - run **Chromium + Firefox + WebKit**.

### Scope formats per engine

- Chromium: `svg`, `png`, `pdf`
- Firefox/WebKit: `svg` (+ `png` if valuable), **skip `pdf`** (Chromium-only)

## Phase 4 — Speed Up Per-Test Execution Under Playwright Runner (ongoing)

- Reuse a single launched browser per worker; create fresh contexts per test.
- Tune `workers` for CI (often 2–4 is optimal for CPU-heavy rendering).
- Replace “many tiny tests” with parameterized tests that reuse setup safely (e.g., one context per diagram file with multiple assertions).

## Phase 5 — Add True Unit Tests (optional, enables further integration-suite shrink)

- Extract pure functions from `src/index.js` and test with Jest:
  - markdown extraction (code block detection)
  - output filename mapping for markdown/multi-diagram output
  - stdout rules and outputFormat inference
  - argument validation/error cases
- Once unit coverage exists, reduce PR-time browser matrix further to representative diagrams.

## Suggested End State (target)

- `npm run test:unit` (Jest): fast, deterministic, no browsers.
- `npm run test:pw` (Playwright runner): rendering/integration, good artifacts, projects for browser coverage.
- CI:
  - PR: unit + Playwright(Chromium)
  - Nightly: Playwright(all browsers)

