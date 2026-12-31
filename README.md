# qte77.github.io

Account blog — live at [qte77.github.io](https://qte77.github.io).

Notes on AI agents, ML, evaluation, GitHub Actions, and lab automation —
accompanying the work at [github.com/qte77](https://github.com/qte77).

## Build

Jekyll, built by GitHub Pages from `master`. There is no Gemfile; the
`github-pages` gem brings Jekyll and the plugins. To preview locally with
Ruby 3:

```bash
gem install github-pages
jekyll serve --baseurl ""
```

`--baseurl ""` is needed because `_config.yml` sets it to `/`, which gives
`//assets/...` links locally. For an exact match with production, install the versions listed on
[pages.github.com/versions](https://pages.github.com/versions/). The site needs
no environment variables or keys.

## Checks

On pull requests, CI lints the Markdown files in the root folder, checks links in
all Markdown files and lints the workflows. Posts and pages are not linted, so
run that yourself:

```bash
markdownlint-cli2 "README.md" "_posts/<your-post>.md"
lychee "**/*.md"
```

Fix or unlink a dead link rather than adding it to `lychee.toml`.

## Machine-readable files

[/developers/](https://qte77.github.io/developers/) lists them. Do not edit
`llms.txt` by hand: change `.github/templates/llms.txt.tpl`, and a workflow
opens a pull request with the new file. That pull request cannot be merged yet;
see [#82](https://github.com/qte77/qte77.github.io/issues/82).

## Theme

A custom theme — the EyeRest warm, zero-blue palette (light/dark), self-hosted
brand fonts (Inter + JetBrains Mono), and bespoke SEO/GEO. Originally
bootstrapped from [Reverie](https://github.com/amitmerchant1990/reverie) (MIT)
by [Amit Merchant](https://www.amitmerchant.com), since heavily diverged.
