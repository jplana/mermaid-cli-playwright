The text below is taken from Issue #331.

If you run mermaid-cli with the `--help` flag, there's an option for `--playwrightConfigFile`, which is a JSON configuration file for playwright.

These are options passed to [`playwright.launch`](https://playwright.dev/docs/api/class-browsertype#browser-type-launch).

The useful options for you are:
  - [`executablePath`](https://playwright.dev/docs/api/class-browsertype#browser-type-launch-option-executable-path) Path to a browser executable to use instead of the bundled Chromium. Note that Playwright is only guaranteed to work with the bundled Chromium, so use this setting at your own risk.
  - [`timeout`](https://playwright.dev/docs/api/class-browsertype#browser-type-launch-option-timeout) can be used to increase/decrease timeout before playwright throws an error

You'll probably want a file called `playwrightConfigFile.json` with contents:

```json
{
  "executablePath": "C:\\path\\to\\your\\chrome.exe"
}
```

Then run mermaid-cli with option `mmdc --playwrightConfigFile playwrightConfigFile.json`.

Btw, if you set `PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1` as an env variable when running `yarn install` or `npm install`, it should skip downloading CHROMIUM too.
