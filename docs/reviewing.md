# Reviewing a PR

## Running CI steps that require secrets from a fork

Some CI steps (for example, publishing images/packages or uploading snapshots)
may require GitHub Secrets, which are not available to workflows triggered from
forks.

After review, you can bring a fork PR branch into the main repo to run those
steps with secrets available:

```bash
git switch -c "<NAME_OF_YOUR_BRANCH>"
git pull "https://github.com/<NAME_OF_YOUR_USERNAME>/mermaid-cli-playwright.git" "<NAME_OF_YOUR_BRANCH>"
# Make sure the commit hash matches the commit hash of the PR you reviewed
git log --max-count=1
git push git@github.com:jplana/mermaid-cli-playwright.git "<NAME_OF_YOUR_BRANCH>"
```

After pushing, CI should re-run on that commit, and Percy should show up on the
PR after a few minutes, **as long as both branches have the same commit hash**.
